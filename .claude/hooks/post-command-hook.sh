#!/bin/bash

# Post-command hook for To-Do Project
# Triggers notifications after command execution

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

# Main post-command logic
if [ $# -gt 0 ]; then
    COMMAND="$1"
    EXIT_CODE="${2:-0}"
    AGENT_TYPE=$(get_agent_from_command "$COMMAND")
    
    # Determine success/failure
    if [ "$EXIT_CODE" -eq 0 ]; then
        STATUS="completed"
        NOTIFICATION_EVENT="command-completed"
    else
        STATUS="failed"
        NOTIFICATION_EVENT="command-failed"
    fi
    
    # Log the command completion
    echo "[$(date)] Post-command hook: $AGENT_TYPE $COMMAND $STATUS (exit code: $EXIT_CODE)" >> "$PROJECT_ROOT/.claude/logs/command-history.log"
    
    # Notify command execution completion
    node "$NOTIFICATION_SYSTEM" "$AGENT_TYPE" "$NOTIFICATION_EVENT" "{\"command\": \"$COMMAND\", \"exitCode\": $EXIT_CODE, \"status\": \"$STATUS\", \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"}" 2>/dev/null
    
    # Specific post-command notifications based on success/failure
    if [ "$EXIT_CODE" -eq 0 ]; then
        # Success notifications
        case "$COMMAND" in
            /swift-scaffold*)
                node "$NOTIFICATION_SYSTEM" "ios-developer" "swiftui-view-generated" "{\"viewName\": \"${2:-UnknownView}\"}" 2>/dev/null
                ;;
            /coredata-model*)
                node "$NOTIFICATION_SYSTEM" "ios-developer" "coredata-model-created" "{\"entityName\": \"${2:-UnknownEntity}\"}" 2>/dev/null
                ;;
            /build-testflight*)
                # Generate a mock build number for demonstration
                BUILD_NUMBER=$(date +%Y%m%d%H%M)
                node "$NOTIFICATION_SYSTEM" "ios-developer" "testflight-upload-completed" "{\"buildNumber\": \"$BUILD_NUMBER\", \"buildType\": \"${2:-release}\"}" 2>/dev/null
                ;;
            /api-scaffold*)
                node "$NOTIFICATION_SYSTEM" "fullstack-developer" "api-endpoint-created" "{\"route\": \"${2:-/api/unknown}\"}" 2>/dev/null
                ;;
            /db-migrate*)
                node "$NOTIFICATION_SYSTEM" "fullstack-developer" "database-migration-completed" "{\"migrationName\": \"${2:-unknown}\"}" 2>/dev/null
                ;;
            /deploy-approve*)
                node "$NOTIFICATION_SYSTEM" "tech-lead" "deployment-approved" "{\"environment\": \"${2:-production}\", \"version\": \"${3:-latest}\"}" 2>/dev/null
                ;;
            /test-suite-gen*)
                node "$NOTIFICATION_SYSTEM" "qa-testing" "test-suite-generated" "{\"feature\": \"${2:-unknown-feature}\"}" 2>/dev/null
                ;;
            /regression-run*)
                node "$NOTIFICATION_SYSTEM" "qa-testing" "regression-test-passed" "{}" 2>/dev/null
                ;;
            /security-scan*)
                # Generate mock security scan results
                node "$NOTIFICATION_SYSTEM" "qa-testing" "security-scan-completed" "{\"criticalCount\": 0, \"highCount\": 1}" 2>/dev/null
                ;;
            /perf-benchmark*)
                node "$NOTIFICATION_SYSTEM" "qa-testing" "performance-benchmark-completed" "{\"target\": \"${2:-unknown}\", \"passed\": true}" 2>/dev/null
                ;;
            /release-decision*)
                node "$NOTIFICATION_SYSTEM" "tech-lead" "release-decision" "{\"version\": \"${2:-v1.0.0}\", \"approved\": true}" 2>/dev/null
                ;;
            /arch-review*)
                node "$NOTIFICATION_SYSTEM" "tech-lead" "architecture-review-completed" "{\"feature\": \"${2:-unknown-feature}\"}" 2>/dev/null
                ;;
        esac
    else
        # Failure notifications
        case "$COMMAND" in
            /build-testflight*)
                node "$NOTIFICATION_SYSTEM" "ios-developer" "testflight-upload-failed" "{\"error\": \"Build failed with exit code $EXIT_CODE\"}" 2>/dev/null
                ;;
            /db-migrate*)
                node "$NOTIFICATION_SYSTEM" "fullstack-developer" "migration-failed" "{\"migrationName\": \"${2:-unknown}\", \"error\": \"Migration failed with exit code $EXIT_CODE\"}" 2>/dev/null
                ;;
            /cloud-deploy*)
                node "$NOTIFICATION_SYSTEM" "fullstack-developer" "staging-deployment-failed" "{\"service\": \"${2:-unknown}\", \"error\": \"Deployment failed with exit code $EXIT_CODE\"}" 2>/dev/null
                ;;
            /regression-run*)
                node "$NOTIFICATION_SYSTEM" "qa-testing" "regression-test-failed" "{\"failedCount\": \"unknown\", \"exitCode\": $EXIT_CODE}" 2>/dev/null
                ;;
            /deploy-approve*)
                node "$NOTIFICATION_SYSTEM" "tech-lead" "deployment-blocked" "{\"environment\": \"${2:-production}\", \"reason\": \"Deployment checks failed\"}" 2>/dev/null
                ;;
        esac
    fi
fi

# Voice notification for task completion
if [ "$EXIT_CODE" -eq 0 ]; then
    # Success - announce task completion with voice
    TASK_NAME=$(echo "$COMMAND" | sed 's/^\/*//' | sed 's/-/ /g')
    node "$HOOK_DIR/voice-notification.js" task-completed "$TASK_NAME completed successfully" "$AGENT_TYPE" 2>/dev/null &
else
    # Failure - announce with error voice
    TASK_NAME=$(echo "$COMMAND" | sed 's/^\/*//' | sed 's/-/ /g')
    node "$HOOK_DIR/voice-notification.js" task-completed "$TASK_NAME failed" "$AGENT_TYPE" 2>/dev/null &
fi

# Always exit successfully
exit 0