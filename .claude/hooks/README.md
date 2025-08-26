# To-Do Project Notification Hook System

## 📢 Overview

This notification hook system provides real-time notifications for agent activities in the To-Do project. It monitors agent commands, activities, and events, sending contextual macOS notifications to keep you informed of development progress.

## 🎯 Features

- **Real-time Notifications**: Instant notifications for all agent activities
- **Agent-Specific Events**: Tailored notifications for each agent type
- **Smart Filtering**: Configurable notification priorities and quiet hours
- **Rich Context**: Detailed information with each notification
- **Sound Management**: Custom sound schemes for different event types
- **Activity Logging**: Complete audit trail of all agent activities

## 🔧 System Components

### Core Files

1. **`notification-system.js`** - Main notification engine
2. **`pre-command-hook.sh`** - Pre-command execution hooks
3. **`post-command-hook.sh`** - Post-command completion hooks  
4. **`agent-activity-hook.js`** - Agent activity monitoring
5. **`config.json`** - Notification configuration and settings

## 🚀 Setup Instructions

### 1. Enable macOS Notifications

```bash
# Grant Terminal notification permissions in macOS System Preferences
# System Preferences > Notifications > Terminal > Allow Notifications
```

### 2. Test the Notification System

```bash
# Test basic notification
node .claude/hooks/notification-system.js tech-lead pr-review-requested '{"prNumber": 42}'

# Test agent activity monitoring
node .claude/hooks/agent-activity-hook.js ios-developer feature-development-started '{"feature": "TaskList"}'
```

### 3. Configure Notifications

Edit `.claude/hooks/config.json` to customize:
- Enable/disable specific notification types
- Set sound preferences
- Configure quiet hours
- Adjust priority levels

## 📋 Agent Notification Events

### 🎯 Tech Lead Agent

| Event | Description | Priority | Sound |
|-------|-------------|----------|-------|
| `pr-review-requested` | Pull request needs review | High | Ping |
| `deployment-approved` | Production deployment authorized | High | Hero |
| `deployment-blocked` | Deployment blocked by checks | Critical | Basso |
| `architecture-review-completed` | Architecture analysis finished | Medium | Glass |
| `conflict-resolved` | Technical conflict resolved | Medium | Hero |
| `release-decision` | Go/no-go release decision made | Critical | Hero/Basso |

### 📱 iOS Developer Agent

| Event | Description | Priority | Sound |
|-------|-------------|----------|-------|
| `testflight-upload-started` | Build upload to TestFlight started | Medium | Ping |
| `testflight-upload-completed` | TestFlight upload successful | Medium | Hero |
| `testflight-upload-failed` | TestFlight upload failed | Critical | Basso |
| `swiftui-view-generated` | SwiftUI component created | Low | Glass |
| `coredata-model-created` | Core Data model configured | Low | Glass |
| `ios-feature-implemented` | iOS feature completed | Medium | Hero |
| `build-failed` | iOS build failed | Critical | Basso |

### 🔧 Full-Stack Developer Agent

| Event | Description | Priority | Sound |
|-------|-------------|----------|-------|
| `api-endpoint-created` | REST API endpoint ready | Medium | Glass |
| `database-migration-completed` | Migration executed successfully | Medium | Hero |
| `migration-failed` | Migration failed | Critical | Basso |
| `staging-deployment-started` | Deployment to staging started | Medium | Ping |
| `staging-deployment-completed` | Staging deployment successful | Medium | Hero |
| `staging-deployment-failed` | Staging deployment failed | Critical | Basso |
| `auth-system-ready` | Authentication system configured | Medium | Hero |
| `load-test-completed` | Performance testing finished | Low | Glass |

### 🧪 QA/Testing Agent

| Event | Description | Priority | Sound |
|-------|-------------|----------|-------|
| `test-suite-generated` | Test suite created | Low | Glass |
| `regression-test-started` | Regression testing started | Medium | Ping |
| `regression-test-passed` | All regression tests passed | Medium | Hero |
| `regression-test-failed` | Regression tests failed | Critical | Basso |
| `critical-bug-found` | Critical severity bug detected | Critical | Basso |
| `release-blocked` | Release blocked by QA | Critical | Basso |
| `security-scan-completed` | Security scan finished | Medium | Hero/Basso |
| `performance-benchmark-completed` | Performance testing done | Low | Glass |
| `testflight-beta-feedback` | New beta feedback received | Low | Ping |

## 🔊 Sound Scheme

- **Hero** - Success notifications (deployments, completions)
- **Ping** - Activity start notifications (builds, tests starting)
- **Basso** - Error/Critical notifications (failures, blocks)
- **Glass** - Info notifications (feature completion, creation)
- **Pop** - System notifications (agent activation)

## 📝 Usage Examples

### Manual Notifications

```bash
# Notify successful TestFlight upload
node .claude/hooks/notification-system.js ios-developer testflight-upload-completed '{"buildNumber": "123", "buildType": "release"}'

# Notify critical bug found
node .claude/hooks/notification-system.js qa-testing critical-bug-found '{"bugId": "BUG-001", "severity": "critical"}'

# Notify deployment approval
node .claude/hooks/notification-system.js tech-lead deployment-approved '{"environment": "production", "version": "v1.0.0"}'
```

### Agent Activity Monitoring

```bash
# Monitor iOS development activity
node .claude/hooks/agent-activity-hook.js ios-developer ui-component-created '{"viewName": "TaskListView", "hasTests": true}'

# Monitor backend development
node .claude/hooks/agent-activity-hook.js fullstack-developer api-development-started '{"endpoint": "/api/tasks", "method": "CRUD"}'

# Monitor QA activities
node .claude/hooks/agent-activity-hook.js qa-testing bug-detection '{"bugId": "BUG-001", "severity": "high", "component": "authentication"}'
```

## 📊 Logging and Monitoring

All notifications and agent activities are logged in:

- **Notifications**: `.claude/logs/notifications.log`
- **Agent Activity**: `.claude/logs/agent-activity.log`
- **Command History**: `.claude/logs/command-history.log`

## ⚙️ Configuration Options

### Notification Priorities

- **Critical**: Immediate attention required (failures, blocks)
- **High**: Important but not urgent (approvals, completions)
- **Medium**: Standard workflow notifications
- **Low**: Informational notifications

### Time Filters

- **Quiet Hours**: Disable notifications during specified hours
- **Working Hours**: Enhanced notifications during work hours
- **Minimum Interval**: Prevent notification spam

### Integration Options (Future)

- **Slack**: Team channel notifications
- **Discord**: Development server alerts
- **Email**: Summary reports and critical alerts

## 🔧 Troubleshooting

### macOS Permission Issues

```bash
# Reset notification permissions
tccutil reset Notifications com.apple.Terminal

# Check notification settings
osascript -e 'display notification "Test" with title "Permission Test"'
```

### Hook Execution Issues

```bash
# Check hook permissions
ls -la .claude/hooks/*.sh

# Make hooks executable
chmod +x .claude/hooks/*.sh

# Test hook directly
./.claude/hooks/pre-command-hook.sh /test-command
```

### Debugging Notifications

```bash
# Enable debug logging
export DEBUG_NOTIFICATIONS=true

# Test with verbose output
node .claude/hooks/notification-system.js system error-occurred '{"component": "test", "error": "debug test"}'
```

## 🎯 Integration with Claude Code

The hook system automatically integrates with Claude Code agent commands. When you execute agent commands, notifications are triggered automatically:

1. **Pre-command**: Notification sent when command starts
2. **Post-command**: Success/failure notification based on exit code
3. **Activity monitoring**: Context-aware notifications based on agent type and command

This provides real-time visibility into all development activities across the agent team.