#!/bin/bash

# Task Completion Voice Hook
# Announces when any task or workflow is completed

HOOK_DIR="$(dirname "$0")"
VOICE_SYSTEM="$HOOK_DIR/voice-notification.js"

# Function to announce task completion with voice
announce_completion() {
    local task_description="$1"
    local agent_type="${2:-system}"
    local success="${3:-true}"
    
    if [ "$success" = "true" ]; then
        node "$VOICE_SYSTEM" task-completed "$task_description completed successfully" "$agent_type" 2>/dev/null &
    else
        node "$VOICE_SYSTEM" task-completed "$task_description encountered issues" "$agent_type" 2>/dev/null &
    fi
}

# Function to announce workflow completion
announce_workflow_completion() {
    local workflow_name="$1"
    local agent_count="${2:-1}"
    local duration="${3:-unknown duration}"
    
    node "$VOICE_SYSTEM" workflow-completed "$workflow_name workflow finished with $agent_count agents in $duration" "system" 2>/dev/null &
}

# Function to announce agent activity completion
announce_agent_activity() {
    local agent_type="$1"
    local activity="$2"
    local success="${3:-true}"
    
    if [ "$success" = "true" ]; then
        case "$agent_type" in
            "tech-lead")
                node "$VOICE_SYSTEM" tech-lead "${activity}-completed" "{}" 2>/dev/null &
                ;;
            "ios-developer")
                node "$VOICE_SYSTEM" ios-developer "${activity}-completed" "{}" 2>/dev/null &
                ;;
            "fullstack-developer")
                node "$VOICE_SYSTEM" fullstack-developer "${activity}-completed" "{}" 2>/dev/null &
                ;;
            "qa-testing")
                node "$VOICE_SYSTEM" qa-testing "${activity}-completed" "{}" 2>/dev/null &
                ;;
        esac
    fi
}

# Main execution
if [ $# -gt 0 ]; then
    case "$1" in
        "task")
            announce_completion "$2" "$3" "$4"
            ;;
        "workflow")
            announce_workflow_completion "$2" "$3" "$4"
            ;;
        "agent-activity")
            announce_agent_activity "$2" "$3" "$4"
            ;;
        *)
            announce_completion "$1" "$2" "$3"
            ;;
    esac
else
    echo "Usage: $0 <task|workflow|agent-activity> <description> [agent_type] [success]"
    echo "Examples:"
    echo "  $0 task 'SwiftUI view generation' ios-developer true"
    echo "  $0 workflow 'Feature development' 3 '2 hours'"
    echo "  $0 agent-activity tech-lead architecture-review true"
fi