#!/bin/bash

# Pre-command hook for To-Do Project
# Triggers notifications before command execution

HOOK_DIR="$(dirname "$0")"
PROJECT_ROOT="$(dirname "$HOOK_DIR")"
NOTIFICATION_SYSTEM="$HOOK_DIR/notification-system.js"

# Function to extract agent type from command
get_agent_from_command() {
    local command="$1"
    
    case "$command" in
        /arch-review*|/code-quality-check*|/deploy-approve*|/conflict-resolve*|/sprint-plan*|/tech-debt-analysis*|/security-audit*|/performance-review*|/release-decision*)
            echo "tech-lead"
            ;;
        /swift-scaffold*|/coredata-model*|/api-connect*|/build-testflight*|/ios-feature*|/ui-test-gen*|/dependency-add*|/widget-create*|/notification-setup*)
            echo "ios-developer"
            ;;
        /api-scaffold*|/db-migrate*|/auth-setup*|/query-optimize*|/cloud-deploy*|/monitor-setup*|/api-doc-gen*|/load-test*|/backup-config*)
            echo "fullstack-developer"
            ;;
        /test-suite-gen*|/bug-report*|/beta-manage*|/regression-run*|/perf-benchmark*|/security-scan*|/release-validate*|/coverage-report*|/automation-setup*)
            echo "qa-testing"
            ;;
        *)
            echo "system"
            ;;
    esac
}

# Main pre-command logic
if [ $# -gt 0 ]; then
    COMMAND="$1"
    AGENT_TYPE=$(get_agent_from_command "$COMMAND")
    
    # Notify command execution start
    node "$NOTIFICATION_SYSTEM" "$AGENT_TYPE" "command-started" "{\"command\": \"$COMMAND\", \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"}" 2>/dev/null
    
    # Log the command execution
    echo "[$(date)] Pre-command hook: $AGENT_TYPE executing $COMMAND" >> "$PROJECT_ROOT/.claude/logs/command-history.log"
    
    # Specific pre-command notifications
    case "$COMMAND" in
        /build-testflight*)
            node "$NOTIFICATION_SYSTEM" "ios-developer" "testflight-upload-started" "{\"buildType\": \"${2:-release}\"}" 2>/dev/null
            ;;
        /deploy-approve*)
            node "$NOTIFICATION_SYSTEM" "tech-lead" "deployment-review-started" "{\"environment\": \"${2:-production}\"}" 2>/dev/null
            ;;
        /regression-run*)
            node "$NOTIFICATION_SYSTEM" "qa-testing" "regression-test-started" "{}" 2>/dev/null
            ;;
        /db-migrate*)
            node "$NOTIFICATION_SYSTEM" "fullstack-developer" "migration-started" "{\"migrationName\": \"${2:-unknown}\"}" 2>/dev/null
            ;;
    esac
fi

# Always exit successfully to allow command to proceed
exit 0