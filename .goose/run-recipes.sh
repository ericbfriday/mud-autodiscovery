#!/bin/bash

################################################################################
# Goose Recipe Runner - Master script for local recipe execution
################################################################################

set -euo pipefail

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RECIPES_DIR="$SCRIPT_DIR/recipes"
LOGS_DIR="$SCRIPT_DIR/logs"
SESSION_DIR="$SCRIPT_DIR/sessions"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging
log_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

log_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

log_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

log_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Initialize directories
init_dirs() {
    mkdir -p "$LOGS_DIR" "$SESSION_DIR"
    log_info "Initialized directories"
}

# List available recipes
list_recipes() {
    log_info "Available recipes:"
    echo
    for recipe in "$RECIPES_DIR"/*.yaml; do
        if [ -f "$recipe" ]; then
            name=$(basename "$recipe" .yaml)
            description=$(grep "^description:" "$recipe" | cut -d: -f2- | xargs)
            schedule=$(grep "^schedule:" "$recipe" | cut -d: -f2- | xargs)
            echo -e "  ${GREEN}$name${NC}"
            echo -e "    Description: $description"
            echo -e "    Schedule: ${YELLOW}$schedule${NC}"
            echo
        fi
    done
}

# Validate recipe
validate_recipe() {
    local recipe_name=$1
    local recipe_file="$RECIPES_DIR/$recipe_name.yaml"

    if [ ! -f "$recipe_file" ]; then
        log_error "Recipe not found: $recipe_name"
        return 1
    fi

    # Basic YAML validation
    if ! command -v yq &> /dev/null; then
        log_warning "yq not installed, skipping YAML validation"
        return 0
    fi

    if ! yq eval . "$recipe_file" > /dev/null 2>&1; then
        log_error "Invalid YAML in recipe: $recipe_name"
        return 1
    fi

    log_success "Recipe validated: $recipe_name"
    return 0
}

# Execute recipe
run_recipe() {
    local recipe_name=$1
    local dry_run=${2:-false}
    local recipe_file="$RECIPES_DIR/$recipe_name.yaml"
    local timestamp=$(date +%Y%m%d-%H%M%S)
    local log_file="$LOGS_DIR/$recipe_name-$timestamp.log"

    log_info "Running recipe: $recipe_name"
    log_info "Log file: $log_file"

    # Change to project root
    cd "$PROJECT_ROOT"

    # Get total number of steps
    local total_steps=$(yq eval '.steps | length' "$recipe_file" 2>/dev/null || echo "0")

    if [ "$total_steps" -eq 0 ]; then
        log_error "No steps found in recipe"
        return 1
    fi

    # Execute each step
    local step_num=0
    while [ $step_num -lt $total_steps ]; do
        # Extract individual step script and name
        local step_script=$(yq eval ".steps[$step_num].script" "$recipe_file" 2>/dev/null || echo "")
        local step_name=$(yq eval ".steps[$step_num].name" "$recipe_file" 2>/dev/null || echo "Step $((step_num + 1))")

        if [ -n "$step_script" ]; then
            log_info "Step $((step_num + 1))/$total_steps: $step_name"

            if [ "$dry_run" = "true" ]; then
                echo -e "${YELLOW}[DRY RUN]${NC} Would execute:"
                echo "$step_script"
                echo ""
            else
                # Execute entire script block as one unit
                if bash -c "$step_script" >> "$log_file" 2>&1; then
                    log_success "Step $((step_num + 1)) completed"
                else
                    log_error "Step $((step_num + 1)) failed: $step_name"
                    log_info "Check log: $log_file"
                    return 1
                fi
            fi
        fi

        ((step_num++))
    done

    if [ "$dry_run" = "false" ]; then
        log_success "Recipe completed: $recipe_name"
        log_info "Log file: $log_file"
    fi

    return 0
}

# Run all recipes
run_all_recipes() {
    local dry_run=${1:-false}
    local failed=()

    for recipe in "$RECIPES_DIR"/*.yaml; do
        if [ -f "$recipe" ]; then
            name=$(basename "$recipe" .yaml)
            if ! run_recipe "$name" "$dry_run"; then
                failed+=("$name")
            fi
            echo
        fi
    done

    # Report failures
    if [ ${#failed[@]} -gt 0 ]; then
        log_error "Failed recipes:"
        for recipe in "${failed[@]}"; do
            echo "  - $recipe"
        done
        return 1
    fi

    log_success "All recipes completed successfully"
    return 0
}

# Show recipe status
show_status() {
    log_info "Recipe Execution Status"
    echo

    # Recent logs
    log_info "Recent executions:"
    ls -lt "$LOGS_DIR"/*.log 2>/dev/null | head -n 10 || echo "No recent logs"
    echo

    # Active sessions
    log_info "Active sessions:"
    ls -lt "$SESSION_DIR" 2>/dev/null | head -n 5 || echo "No active sessions"
}

# Show recipe history
show_history() {
    local recipe_name=$1

    if [ -z "$recipe_name" ]; then
        log_info "All recipe executions:"
        ls -lt "$LOGS_DIR"/*.log 2>/dev/null || echo "No history available"
    else
        log_info "History for recipe: $recipe_name"
        ls -lt "$LOGS_DIR/$recipe_name-"*.log 2>/dev/null || echo "No history for $recipe_name"
    fi
}

# View logs
view_logs() {
    local recipe_name=$1
    local follow=${2:-false}

    if [ -z "$recipe_name" ]; then
        log_error "Recipe name required"
        return 1
    fi

    local latest_log=$(ls -t "$LOGS_DIR/$recipe_name-"*.log 2>/dev/null | head -n 1)

    if [ -z "$latest_log" ]; then
        log_error "No logs found for: $recipe_name"
        return 1
    fi

    log_info "Viewing log: $latest_log"

    if [ "$follow" = "true" ]; then
        tail -f "$latest_log"
    else
        cat "$latest_log"
    fi
}

# Cleanup old logs
cleanup_logs() {
    local days=${1:-30}

    log_info "Cleaning logs older than $days days"

    find "$LOGS_DIR" -name "*.log" -mtime +$days -delete
    find "$SESSION_DIR" -mtime +$days -type f -delete

    log_success "Cleanup completed"
}

# Schedule recipes with cron
schedule_recipes() {
    log_info "Installing cron schedules..."

    # Generate crontab entries
    local cron_file="/tmp/goose-recipes.cron"
    crontab -l > "$cron_file" 2>/dev/null || echo "# Goose Recipes" > "$cron_file"

    # Add recipes
    cat >> "$cron_file" <<EOF

# Goose Recipes - Auto-generated
0 9 * * * cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 01-daily-discovery
0 2 * * * cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 02-nightly-testing
0 10 * * 1 cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 03-weekly-development
0 * * * * cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 04-continuous-improvement
0 9 1 * * cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 05-monthly-architecture
0 6 * * 3 cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 06-protocol-documentation
0 */6 * * * cd $PROJECT_ROOT && $SCRIPT_DIR/run-recipes.sh run 07-integration-testing
EOF

    # Install crontab
    crontab "$cron_file"
    rm "$cron_file"

    log_success "Cron schedules installed"
    log_info "View with: crontab -l"
}

# Unschedule recipes
unschedule_recipes() {
    log_info "Removing cron schedules..."

    local cron_file="/tmp/goose-recipes.cron"
    crontab -l > "$cron_file" 2>/dev/null || true

    # Remove Goose recipe entries
    sed -i.bak '/# Goose Recipes/,/07-integration-testing/d' "$cron_file"

    # Install cleaned crontab
    crontab "$cron_file"
    rm "$cron_file" "$cron_file.bak"

    log_success "Cron schedules removed"
}

# Usage
usage() {
    cat <<EOF
Goose Recipe Runner

Usage: $0 <command> [options]

Commands:
  list                      List all available recipes
  run <recipe>              Run a specific recipe
  run-all                   Run all recipes
  dry-run <recipe>          Preview recipe without executing
  validate <recipe>         Validate recipe syntax
  status                    Show recipe execution status
  history [recipe]          Show execution history
  logs <recipe> [--follow]  View recipe logs
  cleanup [days]            Cleanup old logs (default: 30 days)
  schedule                  Install cron schedules
  unschedule                Remove cron schedules
  help                      Show this help message

Examples:
  $0 list
  $0 run 01-daily-discovery
  $0 dry-run 03-weekly-development
  $0 logs 02-nightly-testing --follow
  $0 cleanup 60
  $0 schedule

Environment:
  Set TAVILY_API_KEY in .env.local before running recipes
EOF
}

# Main
main() {
    init_dirs

    case "${1:-help}" in
        list)
            list_recipes
            ;;
        run)
            if [ -z "${2:-}" ]; then
                log_error "Recipe name required"
                exit 1
            fi
            validate_recipe "$2" && run_recipe "$2"
            ;;
        run-all)
            run_all_recipes
            ;;
        dry-run)
            if [ -z "${2:-}" ]; then
                log_error "Recipe name required"
                exit 1
            fi
            validate_recipe "$2" && run_recipe "$2" true
            ;;
        validate)
            if [ -z "${2:-}" ]; then
                log_error "Recipe name required"
                exit 1
            fi
            validate_recipe "$2"
            ;;
        status)
            show_status
            ;;
        history)
            show_history "${2:-}"
            ;;
        logs)
            if [ -z "${2:-}" ]; then
                log_error "Recipe name required"
                exit 1
            fi
            view_logs "$2" "${3:-}"
            ;;
        cleanup)
            cleanup_logs "${2:-30}"
            ;;
        schedule)
            schedule_recipes
            ;;
        unschedule)
            unschedule_recipes
            ;;
        help|--help|-h)
            usage
            ;;
        *)
            log_error "Unknown command: $1"
            usage
            exit 1
            ;;
    esac
}

main "$@"
