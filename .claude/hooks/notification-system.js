#!/usr/bin/env node

// Local Notification Hook System for To-Do Project Agents
// Triggers notifications based on agent activities and events

const { execSync } = require('child_process');
const fs = require('fs');
const path = require('path');

class NotificationSystem {
  constructor() {
    this.projectName = "To-Do Project";
    this.logFile = path.join(__dirname, '../logs/notifications.log');
    this.ensureLogDirectory();
  }

  ensureLogDirectory() {
    const logDir = path.dirname(this.logFile);
    if (!fs.existsSync(logDir)) {
      fs.mkdirSync(logDir, { recursive: true });
    }
  }

  // Log notification events
  log(message) {
    const timestamp = new Date().toISOString();
    const logEntry = `[${timestamp}] ${message}\n`;
    fs.appendFileSync(this.logFile, logEntry);
    console.log(`📝 ${message}`);
  }

  // Send macOS notification
  sendNotification(title, message, sound = 'default', urgent = false) {
    try {
      const urgentFlag = urgent ? '-sender com.apple.terminal' : '';
      const command = `osascript -e 'display notification "${message}" with title "${this.projectName}" subtitle "${title}" sound name "${sound}"' ${urgentFlag}`;
      execSync(command, { stdio: 'ignore' });
      this.log(`Notification sent: ${title} - ${message}`);
    } catch (error) {
      this.log(`Failed to send notification: ${error.message}`);
    }
  }

  // Tech Lead notifications
  techLeadNotifications(event, data) {
    const notifications = {
      'pr-review-requested': () => {
        this.sendNotification(
          '🔍 PR Review Required',
          `Pull Request #${data.prNumber} needs tech lead review`,
          'Ping',
          true
        );
      },
      'deployment-approved': () => {
        this.sendNotification(
          '✅ Deployment Approved',
          `${data.environment} deployment authorized for ${data.version}`,
          'Hero'
        );
      },
      'deployment-blocked': () => {
        this.sendNotification(
          '🚫 Deployment Blocked',
          `${data.environment} deployment blocked: ${data.reason}`,
          'Basso',
          true
        );
      },
      'architecture-review-completed': () => {
        this.sendNotification(
          '🏗️ Architecture Review Done',
          `Architecture analysis completed for ${data.feature}`,
          'Glass'
        );
      },
      'conflict-resolved': () => {
        this.sendNotification(
          '🤝 Conflict Resolved',
          `Technical conflict ${data.issueId} resolved`,
          'Hero'
        );
      },
      'release-decision': () => {
        const status = data.approved ? '✅ Approved' : '❌ Blocked';
        this.sendNotification(
          `🚀 Release Decision: ${status}`,
          `Version ${data.version} ${data.approved ? 'ready for release' : 'blocked'}`,
          data.approved ? 'Hero' : 'Basso',
          !data.approved
        );
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // iOS Developer notifications
  iOSNotifications(event, data) {
    const notifications = {
      'testflight-upload-started': () => {
        this.sendNotification(
          '📱 TestFlight Upload Started',
          `Building and uploading ${data.buildType} to TestFlight...`,
          'Ping'
        );
      },
      'testflight-upload-completed': () => {
        this.sendNotification(
          '✅ TestFlight Upload Complete',
          `Build ${data.buildNumber} successfully uploaded and processing`,
          'Hero'
        );
      },
      'testflight-upload-failed': () => {
        this.sendNotification(
          '❌ TestFlight Upload Failed',
          `Build failed: ${data.error}`,
          'Basso',
          true
        );
      },
      'swiftui-view-generated': () => {
        this.sendNotification(
          '🎨 SwiftUI View Created',
          `${data.viewName} view generated with MVVM pattern`,
          'Glass'
        );
      },
      'coredata-model-created': () => {
        this.sendNotification(
          '💾 Core Data Model Ready',
          `${data.entityName} model created with repository pattern`,
          'Glass'
        );
      },
      'ios-feature-implemented': () => {
        this.sendNotification(
          '🔧 iOS Feature Complete',
          `${data.featureType} feature implementation finished`,
          'Hero'
        );
      },
      'build-failed': () => {
        this.sendNotification(
          '💥 iOS Build Failed',
          `Build error: ${data.error}`,
          'Basso',
          true
        );
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // Full-Stack Developer notifications
  fullStackNotifications(event, data) {
    const notifications = {
      'api-endpoint-created': () => {
        this.sendNotification(
          '🔌 API Endpoint Ready',
          `${data.route} endpoint created with full CRUD operations`,
          'Glass'
        );
      },
      'database-migration-completed': () => {
        this.sendNotification(
          '🗄️ Migration Complete',
          `Database migration "${data.migrationName}" executed successfully`,
          'Hero'
        );
      },
      'migration-failed': () => {
        this.sendNotification(
          '❌ Migration Failed',
          `Migration "${data.migrationName}" failed: ${data.error}`,
          'Basso',
          true
        );
      },
      'staging-deployment-started': () => {
        this.sendNotification(
          '🚀 Staging Deploy Started',
          `Deploying to ${data.service} staging environment...`,
          'Ping'
        );
      },
      'staging-deployment-completed': () => {
        this.sendNotification(
          '✅ Staging Deploy Complete',
          `Successfully deployed to ${data.service}. URL: ${data.url}`,
          'Hero'
        );
      },
      'staging-deployment-failed': () => {
        this.sendNotification(
          '💥 Staging Deploy Failed',
          `Deployment to ${data.service} failed: ${data.error}`,
          'Basso',
          true
        );
      },
      'auth-system-ready': () => {
        this.sendNotification(
          '🔐 Auth System Ready',
          `${data.provider} authentication system configured and tested`,
          'Hero'
        );
      },
      'load-test-completed': () => {
        this.sendNotification(
          '📊 Load Test Complete',
          `${data.endpoint} performance test finished. Check reports.`,
          'Glass'
        );
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // QA/Testing notifications
  qaNotifications(event, data) {
    const notifications = {
      'test-suite-generated': () => {
        this.sendNotification(
          '🧪 Test Suite Ready',
          `Comprehensive test suite created for ${data.feature}`,
          'Glass'
        );
      },
      'regression-test-started': () => {
        this.sendNotification(
          '🔄 Regression Tests Running',
          'Full regression test suite execution started...',
          'Ping'
        );
      },
      'regression-test-passed': () => {
        this.sendNotification(
          '✅ Regression Tests Passed',
          'All regression tests successful. Quality gate cleared.',
          'Hero'
        );
      },
      'regression-test-failed': () => {
        this.sendNotification(
          '❌ Regression Tests Failed',
          `${data.failedCount} tests failed. Check test reports.`,
          'Basso',
          true
        );
      },
      'critical-bug-found': () => {
        this.sendNotification(
          '🚨 Critical Bug Detected',
          `Critical severity bug found: ${data.bugId}`,
          'Basso',
          true
        );
      },
      'release-blocked': () => {
        this.sendNotification(
          '🛑 Release Blocked by QA',
          `Release blocked: ${data.reason}`,
          'Basso',
          true
        );
      },
      'security-scan-completed': () => {
        const status = data.criticalCount > 0 ? '⚠️ Issues Found' : '✅ Clean';
        this.sendNotification(
          `🔒 Security Scan ${status}`,
          `${data.criticalCount} critical, ${data.highCount} high severity issues`,
          data.criticalCount > 0 ? 'Basso' : 'Hero',
          data.criticalCount > 0
        );
      },
      'performance-benchmark-completed': () => {
        const status = data.passed ? '✅ Passed' : '⚠️ Failed';
        this.sendNotification(
          `📈 Performance Test ${status}`,
          `${data.target} benchmark completed. ${data.passed ? 'Within thresholds' : 'Performance issues detected'}`,
          data.passed ? 'Glass' : 'Ping'
        );
      },
      'testflight-beta-feedback': () => {
        this.sendNotification(
          '📝 Beta Feedback Received',
          `${data.feedbackCount} new feedback items from TestFlight beta testers`,
          'Ping'
        );
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // General system notifications
  systemNotifications(event, data) {
    const notifications = {
      'command-executed': () => {
        this.sendNotification(
          '⚡ Command Executed',
          `${data.agent} executed ${data.command}`,
          'Pop'
        );
      },
      'agent-activated': () => {
        this.sendNotification(
          '🤖 Agent Activated',
          `${data.agentName} agent is now active`,
          'Glass'
        );
      },
      'workflow-completed': () => {
        this.sendNotification(
          '🎯 Workflow Complete',
          `${data.workflowName} completed successfully`,
          'Hero'
        );
      },
      'error-occurred': () => {
        this.sendNotification(
          '⚠️ System Error',
          `Error in ${data.component}: ${data.error}`,
          'Basso',
          true
        );
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // Main notification dispatcher
  notify(agentType, event, data = {}) {
    const dispatchers = {
      'tech-lead': this.techLeadNotifications.bind(this),
      'ios-developer': this.iOSNotifications.bind(this),
      'fullstack-developer': this.fullStackNotifications.bind(this),
      'qa-testing': this.qaNotifications.bind(this),
      'system': this.systemNotifications.bind(this)
    };

    if (dispatchers[agentType]) {
      dispatchers[agentType](event, data);
    } else {
      this.log(`Unknown agent type: ${agentType}`);
    }
  }
}

// Export for use in other files
module.exports = NotificationSystem;

// CLI interface for testing
if (require.main === module) {
  const [,, agentType, event, ...dataArgs] = process.argv;
  
  if (!agentType || !event) {
    console.log('Usage: node notification-system.js <agentType> <event> [data]');
    console.log('Example: node notification-system.js tech-lead pr-review-requested \'{"prNumber": 42}\'');
    process.exit(1);
  }

  const notificationSystem = new NotificationSystem();
  const data = dataArgs.length > 0 ? JSON.parse(dataArgs[0]) : {};
  
  notificationSystem.notify(agentType, event, data);
}