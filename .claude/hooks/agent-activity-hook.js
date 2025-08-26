#!/usr/bin/env node

// Agent Activity Hook for To-Do Project
// Monitors agent activity and sends contextual notifications

const fs = require('fs');
const path = require('path');
const NotificationSystem = require('./notification-system');

class AgentActivityMonitor {
  constructor() {
    this.notificationSystem = new NotificationSystem();
    this.projectRoot = path.resolve(__dirname, '..');
    this.activityLogFile = path.join(this.projectRoot, 'logs/agent-activity.log');
    this.ensureLogDirectory();
  }

  ensureLogDirectory() {
    const logDir = path.dirname(this.activityLogFile);
    if (!fs.existsSync(logDir)) {
      fs.mkdirSync(logDir, { recursive: true });
    }
  }

  logActivity(agentType, activity, data = {}) {
    const timestamp = new Date().toISOString();
    const logEntry = {
      timestamp,
      agent: agentType,
      activity,
      data
    };

    fs.appendFileSync(this.activityLogFile, JSON.stringify(logEntry) + '\n');
    console.log(`📊 Agent Activity: ${agentType} - ${activity}`);
  }

  // Tech Lead activity monitoring
  monitorTechLeadActivity(activity, data) {
    this.logActivity('tech-lead', activity, data);

    const notifications = {
      'pr-review-started': () => {
        this.notificationSystem.notify('tech-lead', 'pr-review-requested', {
          prNumber: data.prNumber,
          author: data.author || 'Unknown',
          branch: data.branch || 'Unknown'
        });
      },
      'architecture-decision-made': () => {
        this.notificationSystem.notify('tech-lead', 'architecture-review-completed', {
          feature: data.feature,
          decision: data.decision,
          impact: data.impact || 'Medium'
        });
      },
      'deployment-review': () => {
        const approved = data.approved || false;
        this.notificationSystem.notify('tech-lead', approved ? 'deployment-approved' : 'deployment-blocked', {
          environment: data.environment,
          version: data.version,
          reason: data.reason
        });
      },
      'sprint-planning-completed': () => {
        this.notificationSystem.notify('tech-lead', 'sprint-plan-ready', {
          sprintName: data.sprintName,
          capacity: data.capacity,
          riskLevel: data.riskLevel || 'Medium'
        });
      },
      'conflict-resolution': () => {
        this.notificationSystem.notify('tech-lead', 'conflict-resolved', {
          issueId: data.issueId,
          stakeholders: data.stakeholders || [],
          solution: data.solution
        });
      }
    };

    if (notifications[activity]) {
      notifications[activity]();
    }
  }

  // iOS Developer activity monitoring
  monitorIOSActivity(activity, data) {
    this.logActivity('ios-developer', activity, data);

    const notifications = {
      'feature-development-started': () => {
        this.notificationSystem.notify('ios-developer', 'development-started', {
          feature: data.feature,
          estimatedTime: data.estimatedTime || 'Unknown',
          complexity: data.complexity || 'Medium'
        });
      },
      'ui-component-created': () => {
        this.notificationSystem.notify('ios-developer', 'swiftui-view-generated', {
          viewName: data.viewName,
          viewType: data.viewType || 'SwiftUI',
          hasTests: data.hasTests || false
        });
      },
      'build-preparation': () => {
        this.notificationSystem.notify('ios-developer', 'build-started', {
          buildType: data.buildType,
          target: data.target || 'iOS',
          configuration: data.configuration || 'Release'
        });
      },
      'testflight-submission': () => {
        this.notificationSystem.notify('ios-developer', 'testflight-upload-started', {
          buildType: data.buildType,
          version: data.version,
          buildNumber: data.buildNumber
        });
      },
      'dependency-management': () => {
        this.notificationSystem.notify('ios-developer', 'dependency-updated', {
          package: data.package,
          version: data.version,
          method: data.method || 'SPM'
        });
      }
    };

    if (notifications[activity]) {
      notifications[activity]();
    }
  }

  // Full-Stack Developer activity monitoring
  monitorFullStackActivity(activity, data) {
    this.logActivity('fullstack-developer', activity, data);

    const notifications = {
      'api-development-started': () => {
        this.notificationSystem.notify('fullstack-developer', 'api-development-started', {
          endpoint: data.endpoint,
          method: data.method || 'CRUD',
          estimated_completion: data.estimatedCompletion
        });
      },
      'database-operation': () => {
        this.notificationSystem.notify('fullstack-developer', 'database-migration-started', {
          operation: data.operation,
          tables: data.tables || [],
          backupCreated: data.backupCreated || false
        });
      },
      'deployment-preparation': () => {
        this.notificationSystem.notify('fullstack-developer', 'staging-deployment-started', {
          service: data.service,
          branch: data.branch || 'main',
          environment: data.environment || 'staging'
        });
      },
      'authentication-setup': () => {
        this.notificationSystem.notify('fullstack-developer', 'auth-system-ready', {
          provider: data.provider,
          features: data.features || [],
          securityLevel: data.securityLevel || 'Standard'
        });
      },
      'performance-optimization': () => {
        this.notificationSystem.notify('fullstack-developer', 'optimization-completed', {
          target: data.target,
          improvementPercent: data.improvementPercent,
          metrics: data.metrics || {}
        });
      }
    };

    if (notifications[activity]) {
      notifications[activity]();
    }
  }

  // QA Testing activity monitoring
  monitorQAActivity(activity, data) {
    this.logActivity('qa-testing', activity, data);

    const notifications = {
      'test-planning': () => {
        this.notificationSystem.notify('qa-testing', 'test-plan-created', {
          feature: data.feature,
          testTypes: data.testTypes || [],
          coverage: data.coverage || 'Unknown'
        });
      },
      'bug-detection': () => {
        this.notificationSystem.notify('qa-testing', data.severity === 'critical' ? 'critical-bug-found' : 'bug-reported', {
          bugId: data.bugId,
          severity: data.severity,
          component: data.component,
          reproducible: data.reproducible || true
        });
      },
      'test-execution': () => {
        const passed = data.result === 'passed';
        this.notificationSystem.notify('qa-testing', passed ? 'test-suite-passed' : 'test-suite-failed', {
          testSuite: data.testSuite,
          passed: data.passed || 0,
          failed: data.failed || 0,
          duration: data.duration
        });
      },
      'beta-testing-management': () => {
        this.notificationSystem.notify('qa-testing', 'testflight-beta-feedback', {
          feedbackCount: data.feedbackCount,
          rating: data.averageRating,
          issues: data.issues || []
        });
      },
      'release-validation': () => {
        const approved = data.approved || false;
        this.notificationSystem.notify('qa-testing', approved ? 'release-approved' : 'release-blocked', {
          version: data.version,
          reason: data.reason,
          criticalIssues: data.criticalIssues || 0
        });
      }
    };

    if (notifications[activity]) {
      notifications[activity]();
    }
  }

  // Main activity monitoring dispatcher
  monitor(agentType, activity, data = {}) {
    const monitors = {
      'tech-lead': this.monitorTechLeadActivity.bind(this),
      'ios-developer': this.monitorIOSActivity.bind(this),
      'fullstack-developer': this.monitorFullStackActivity.bind(this),
      'qa-testing': this.monitorQAActivity.bind(this)
    };

    if (monitors[agentType]) {
      monitors[agentType](activity, data);
    } else {
      console.log(`Unknown agent type for monitoring: ${agentType}`);
    }

    // General system notification for agent activation
    this.notificationSystem.notify('system', 'agent-activated', {
      agentName: agentType,
      activity: activity,
      timestamp: new Date().toISOString()
    });
  }
}

// Export for use in other files
module.exports = AgentActivityMonitor;

// CLI interface for testing
if (require.main === module) {
  const [,, agentType, activity, ...dataArgs] = process.argv;
  
  if (!agentType || !activity) {
    console.log('Usage: node agent-activity-hook.js <agentType> <activity> [data]');
    console.log('Example: node agent-activity-hook.js tech-lead pr-review-started \'{"prNumber": 42, "author": "developer"}\'');
    process.exit(1);
  }

  const monitor = new AgentActivityMonitor();
  const data = dataArgs.length > 0 ? JSON.parse(dataArgs[0]) : {};
  
  monitor.monitor(agentType, activity, data);
}