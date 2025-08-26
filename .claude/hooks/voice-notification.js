#!/usr/bin/env node

// Voice Notification System for To-Do Project
// Provides speech synthesis for agent task completions

const { execSync } = require('child_process');
const fs = require('fs');
const path = require('path');

class VoiceNotificationSystem {
  constructor() {
    this.projectName = "To-Do Project";
    this.voiceEnabled = true;
    this.defaultVoice = "Samantha"; // macOS default voice
    this.speechRate = 180; // words per minute
    this.loadVoiceConfig();
  }

  loadVoiceConfig() {
    try {
      const configPath = path.join(__dirname, 'voice-config.json');
      if (fs.existsSync(configPath)) {
        const config = JSON.parse(fs.readFileSync(configPath, 'utf8'));
        this.voiceEnabled = config.enabled || true;
        this.defaultVoice = config.voice || "Samantha";
        this.speechRate = config.rate || 180;
      }
    } catch (error) {
      console.log('Using default voice configuration');
    }
  }

  // Speak text using macOS speech synthesis
  speak(text, voice = null, rate = null) {
    if (!this.voiceEnabled) return;

    try {
      const selectedVoice = voice || this.defaultVoice;
      const selectedRate = rate || this.speechRate;
      
      // Use macOS 'say' command for speech synthesis
      const command = `say -v "${selectedVoice}" -r ${selectedRate} "${text}"`;
      execSync(command, { stdio: 'ignore' });
      
      console.log(`🔊 Voice: ${text}`);
    } catch (error) {
      console.log(`❌ Voice synthesis failed: ${error.message}`);
    }
  }

  // Tech Lead voice notifications
  techLeadVoiceNotifications(event, data) {
    const notifications = {
      'architecture-review-completed': () => {
        this.speak(`Architecture review completed for ${data.feature}. Ready for implementation.`, "Alex", 170);
      },
      'code-quality-passed': () => {
        this.speak(`Code quality check passed. Pull request ${data.prNumber} approved for merge.`, "Alex", 170);
      },
      'code-quality-failed': () => {
        this.speak(`Code quality issues detected in pull request ${data.prNumber}. Review required.`, "Alex", 160);
      },
      'deployment-approved': () => {
        this.speak(`${data.environment} deployment approved for version ${data.version}. Proceeding with release.`, "Alex", 170);
      },
      'deployment-blocked': () => {
        this.speak(`Deployment blocked! ${data.reason}. Address issues before proceeding.`, "Alex", 150);
      },
      'release-decision-approved': () => {
        this.speak(`Release ${data.version} approved! All quality gates passed. Ready for production.`, "Alex", 180);
      },
      'release-decision-blocked': () => {
        this.speak(`Release ${data.version} blocked due to critical issues. Review required.`, "Alex", 160);
      },
      'conflict-resolved': () => {
        this.speak(`Technical conflict resolved. Team can proceed with development.`, "Alex", 170);
      },
      'sprint-planning-completed': () => {
        this.speak(`Sprint planning completed. Team capacity allocated and priorities set.`, "Alex", 170);
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // iOS Developer voice notifications
  iOSVoiceNotifications(event, data) {
    const notifications = {
      'swiftui-view-completed': () => {
        this.speak(`SwiftUI view ${data.viewName} generated successfully with M V V M pattern and tests.`, "Samantha", 180);
      },
      'coredata-setup-completed': () => {
        this.speak(`Core Data model for ${data.entityName} configured with repository pattern.`, "Samantha", 175);
      },
      'testflight-upload-started': () => {
        this.speak(`TestFlight upload started. Building ${data.buildType} version for beta testing.`, "Samantha", 170);
      },
      'testflight-upload-completed': () => {
        this.speak(`TestFlight upload successful! Build ${data.buildNumber} is now processing.`, "Samantha", 180);
      },
      'testflight-upload-failed': () => {
        this.speak(`TestFlight upload failed. ${data.error}. Check build configuration.`, "Victoria", 160);
      },
      'ios-feature-completed': () => {
        this.speak(`iOS ${data.featureType} feature implementation completed successfully.`, "Samantha", 175);
      },
      'build-successful': () => {
        this.speak(`iOS build completed successfully. Ready for testing.`, "Samantha", 180);
      },
      'build-failed': () => {
        this.speak(`iOS build failed. Check compilation errors and dependencies.`, "Victoria", 160);
      },
      'ui-tests-completed': () => {
        this.speak(`UI test suite for ${data.screenName} generated with page object pattern.`, "Samantha", 170);
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // Full-Stack Developer voice notifications
  fullStackVoiceNotifications(event, data) {
    const notifications = {
      'api-endpoint-completed': () => {
        this.speak(`API endpoint ${data.route} created with full CRUD operations and validation.`, "Daniel", 175);
      },
      'database-migration-completed': () => {
        this.speak(`Database migration ${data.migrationName} executed successfully. Schema updated.`, "Daniel", 170);
      },
      'migration-failed': () => {
        this.speak(`Database migration failed! ${data.error}. Check migration script.`, "Victoria", 160);
      },
      'auth-system-completed': () => {
        this.speak(`${data.provider} authentication system configured and ready for use.`, "Daniel", 175);
      },
      'staging-deployment-completed': () => {
        this.speak(`Staging deployment to ${data.service} completed successfully. Environment ready for testing.`, "Daniel", 170);
      },
      'staging-deployment-failed': () => {
        this.speak(`Staging deployment failed! ${data.error}. Check server configuration.`, "Victoria", 160);
      },
      'api-documentation-completed': () => {
        this.speak(`API documentation generated for ${data.endpoints.length} endpoints. Swagger and Postman collections ready.`, "Daniel", 175);
      },
      'load-test-completed': () => {
        this.speak(`Load testing completed for ${data.endpoint}. Performance metrics within acceptable range.`, "Daniel", 170);
      },
      'query-optimization-completed': () => {
        this.speak(`Database query optimization completed for ${data.table}. Performance improved.`, "Daniel", 175);
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // QA Testing voice notifications
  qaVoiceNotifications(event, data) {
    const notifications = {
      'test-suite-completed': () => {
        this.speak(`Test suite for ${data.feature} generated. Unit, integration, and end-to-end tests ready.`, "Karen", 175);
      },
      'regression-test-completed': () => {
        this.speak(`Regression testing completed. All ${data.totalTests} tests passed successfully.`, "Karen", 180);
      },
      'regression-test-failed': () => {
        this.speak(`Regression testing failed! ${data.failedCount} tests failed. Review required.`, "Victoria", 160);
      },
      'critical-bug-detected': () => {
        this.speak(`Critical bug detected! Bug ${data.bugId} requires immediate attention.`, "Victoria", 150);
      },
      'security-scan-completed': () => {
        const status = data.criticalCount === 0 ? "clean" : `${data.criticalCount} critical issues found`;
        this.speak(`Security scan completed. ${status}. ${data.highCount} high severity issues detected.`, "Karen", 170);
      },
      'performance-benchmark-completed': () => {
        const result = data.passed ? "passed" : "failed";
        this.speak(`Performance benchmark for ${data.target} ${result}. Check detailed metrics.`, "Karen", 175);
      },
      'release-validation-completed': () => {
        const status = data.approved ? "approved" : "blocked";
        this.speak(`Release validation ${status}. Version ${data.version} quality assessment complete.`, "Karen", 170);
      },
      'testflight-feedback-received': () => {
        this.speak(`${data.feedbackCount} new feedback items received from TestFlight beta testers.`, "Karen", 175);
      },
      'coverage-report-completed': () => {
        this.speak(`Test coverage report generated. Coverage at ${data.coveragePercent} percent.`, "Karen", 175);
      }
    };

    if (notifications[event]) {
      notifications[event]();
    }
  }

  // Task completion voice notifications
  taskCompletionVoice(agentType, taskName, success = true, details = {}) {
    const voices = {
      'tech-lead': 'Alex',
      'ios-developer': 'Samantha', 
      'fullstack-developer': 'Daniel',
      'qa-testing': 'Karen'
    };

    const voice = voices[agentType] || this.defaultVoice;
    
    if (success) {
      const successMessages = {
        'tech-lead': `Technical leadership task ${taskName} completed successfully.`,
        'ios-developer': `iOS development task ${taskName} finished. Ready for testing.`,
        'fullstack-developer': `Backend development task ${taskName} completed. API ready for integration.`,
        'qa-testing': `Quality assurance task ${taskName} finished. Results documented.`
      };
      
      this.speak(successMessages[agentType] || `Task ${taskName} completed successfully.`, voice, 180);
    } else {
      this.speak(`Task ${taskName} encountered issues. ${details.error || 'Manual review required.'}`, 'Victoria', 160);
    }
  }

  // General system completion voice
  systemCompletionVoice(workflowName, agentCount, duration) {
    const message = `${workflowName} workflow completed successfully. ${agentCount} agents participated. Total duration ${duration}.`;
    this.speak(message, "Alex", 170);
  }

  // Main voice notification dispatcher
  voiceNotify(agentType, event, data = {}) {
    const dispatchers = {
      'tech-lead': this.techLeadVoiceNotifications.bind(this),
      'ios-developer': this.iOSVoiceNotifications.bind(this),
      'fullstack-developer': this.fullStackVoiceNotifications.bind(this),
      'qa-testing': this.qaVoiceNotifications.bind(this)
    };

    if (dispatchers[agentType]) {
      dispatchers[agentType](event, data);
    } else {
      console.log(`Unknown agent type for voice notification: ${agentType}`);
    }
  }

  // Quick task completion notification
  announceTaskCompletion(taskDescription, agentType = 'system') {
    this.taskCompletionVoice(agentType, taskDescription, true);
  }
}

// Export for use in other files
module.exports = VoiceNotificationSystem;

// CLI interface for testing
if (require.main === module) {
  const [,, agentType, event, ...dataArgs] = process.argv;
  
  if (!agentType || !event) {
    console.log('Usage: node voice-notification.js <agentType> <event> [data]');
    console.log('Example: node voice-notification.js ios-developer testflight-upload-completed \'{"buildNumber": "123"}\'');
    console.log('');
    console.log('Quick task completion:');
    console.log('node voice-notification.js task-completed "SwiftUI view generation" ios-developer');
    process.exit(1);
  }

  const voiceSystem = new VoiceNotificationSystem();
  
  // Handle special case for task completion
  if (agentType === 'task-completed') {
    voiceSystem.announceTaskCompletion(event, dataArgs[0] || 'system');
  } else {
    const data = dataArgs.length > 0 ? JSON.parse(dataArgs[0]) : {};
    voiceSystem.voiceNotify(agentType, event, data);
  }
}