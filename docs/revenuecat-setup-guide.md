# RevenueCat Setup Guide for TodoApp iOS

This guide will walk you through setting up RevenueCat for subscription management in your TodoApp iOS project. This continues from the Firebase setup and focuses on getting RevenueCat integrated and ready for future premium features.

## 📋 Prerequisites

Before starting, ensure you have:
- ✅ Firebase Authentication configured (completed in previous step)
- ✅ iOS project with Bundle ID: `com.todoapp.TodoApp`
- ✅ RevenueCat SDK already added to your project
- 📱 iOS device or simulator for testing

## 🚀 Step 1: Create RevenueCat Account

### 1.1 Sign Up for RevenueCat
1. Go to [https://app.revenuecat.com](https://app.revenuecat.com)
2. Click **"Get Started"** or **"Sign Up"**
3. Choose **"Sign up with Email"** (recommended) or use Google/GitHub
4. Fill in your details:
   - **Email**: Your development email
   - **Password**: Strong password
   - **Company/Project Name**: "TodoApp" or your preferred name
5. Verify your email address when prompted
6. Complete the onboarding survey (optional but helpful)

### 1.2 Dashboard Overview
Once logged in, you'll see the RevenueCat dashboard with:
- **Apps**: Where you'll manage your iOS app
- **Customers**: User subscription data
- **Revenue**: Analytics and metrics
- **Products**: Your subscription offerings

## 🎯 Step 2: Create Your iOS App

### 2.1 Add New App
1. In the RevenueCat dashboard, click **"+ New App"**
2. Fill in the app details:
   - **App Name**: `TodoApp`
   - **Bundle ID**: `com.todoapp.TodoApp` ⚠️ **Must match exactly**
   - **Platform**: Select **iOS**
   - **Store**: Select **App Store**

### 2.2 App Configuration
1. After creating the app, you'll be taken to the app settings
2. Note down your **Public API Key** (starts with "appl_...")
3. Keep this page open - you'll need the API key shortly

> 💡 **Tip**: The Public API Key is safe to include in your app code. The Secret Key (which you won't need for basic setup) should never be in your app.

## 🔧 Step 3: Configure Basic Entitlements

### 3.1 Understanding RevenueCat Concepts
- **Entitlements**: Features users get access to (e.g., "premium_features")
- **Products**: The actual App Store subscriptions/purchases
- **Offerings**: How you present products to users

### 3.2 Create Your First Entitlement
1. In your TodoApp dashboard, go to **"Entitlements"** tab
2. Click **"+ New Entitlement"**
3. Create a basic entitlement:
   - **Entitlement ID**: `premium_features`
   - **Display Name**: `Premium Features`
   - **Description**: `Access to all premium TodoApp features`
4. Click **"Save"**

### 3.3 Create Default Offering
1. Go to **"Offerings"** tab
2. Click **"+ New Offering"**
3. Set up the offering:
   - **Offering ID**: `main`
   - **Display Name**: `Main Offering`
   - **Description**: `Primary subscription offering`
4. Click **"Save"**

> 📝 **Note**: We're creating placeholder structures now. You'll add actual App Store products later when you're ready to implement subscriptions.

## 🔑 Step 4: Integration with iOS Project

### 4.1 Add Your API Key
1. Copy your Public API Key from the RevenueCat dashboard
2. Open your project in Xcode
3. Navigate to `TodoApp/App/TodoAppApp.swift`
4. Replace `"your_revenuecat_public_key_here"` with your actual API key

**Example:**
```swift
// Configure RevenueCat
Purchases.logLevel = .debug
Purchases.configure(withAPIKey: "appl_YourActualKeyHere123")
```

### 4.2 Current Integration Status
Your project already has:
- ✅ RevenueCat SDK imported
- ✅ Basic configuration in `TodoAppApp.swift`
- ✅ `RevenueCatManager` service class
- ✅ Environment object setup

## ✅ Step 5: Verify Integration

### 5.1 Build and Test
1. In Xcode, build your project (`Cmd + B`)
2. Fix any compilation errors if they appear
3. Run the app on simulator or device (`Cmd + R`)

### 5.2 Check Debug Console
Look for RevenueCat logs in the Xcode console:
```
[Purchases] - DEBUG: Debug logging enabled
[Purchases] - DEBUG: SDK Version 4.x.x
[Purchases] - DEBUG: Initial App User ID: (anonymous user id)
```

### 5.3 Success Indicators
✅ **App launches without crashes**
✅ **RevenueCat debug logs appear**
✅ **No API key errors in console**

## 🐛 Troubleshooting Common Issues

### Issue: "Invalid API Key" Error
**Solution:**
- Double-check your API key from RevenueCat dashboard
- Ensure no extra spaces or characters
- Verify you're using the Public API Key, not Secret Key

### Issue: Build Errors
**Solution:**
- Clean build folder (`Cmd + Shift + K`)
- Restart Xcode
- Check that RevenueCat SDK is properly installed

### Issue: No Debug Logs
**Solution:**
- Ensure `Purchases.logLevel = .debug` is set
- Check that RevenueCat configuration happens in `init()`
- Verify the app is actually running your updated code

## 🧪 Step 6: Testing Setup

### 6.1 Sandbox Testing Preparation
For future testing, you'll need:
1. **iOS Simulator or Device** with test Apple ID
2. **App Store Connect** account (for when you add real products)
3. **Test Users** created in App Store Connect

### 6.2 Current Testing Capabilities
With basic setup complete, you can:
- ✅ Verify SDK integration
- ✅ Check user identification
- ✅ Test basic RevenueCat functionality
- 🔄 Add products and test purchases (future step)

## 📱 Step 7: Next Steps (Future Development)

When you're ready to implement subscriptions:

### 7.1 App Store Connect Setup
1. Create subscription products in App Store Connect
2. Link products to RevenueCat entitlements
3. Configure subscription groups and pricing

### 7.2 Code Implementation
1. Use `RevenueCatManager` to check entitlements
2. Implement purchase flows
3. Handle subscription status changes
4. Add paywall UI

### 7.3 Testing
1. Create sandbox test accounts
2. Test purchase flows
3. Verify entitlement delivery
4. Test subscription renewals

## 🎉 Setup Complete!

Congratulations! You've successfully set up RevenueCat for your TodoApp. Here's what you've accomplished:

### ✅ Completed Setup
- RevenueCat account created and configured
- iOS app added with correct Bundle ID
- Basic entitlement structure in place
- SDK integrated and API key configured
- Integration verified and working

### 📋 Current Project Status
- **Firebase**: ✅ Authentication ready
- **RevenueCat**: ✅ Basic setup complete
- **Core Data**: ✅ Task management ready
- **UI**: ✅ Basic views implemented

### 🔄 Ready for Next Phase
Your TodoApp is now ready for:
- Adding premium features to existing functionality
- Implementing subscription purchase flows
- Creating paywall user interfaces
- Testing with real App Store products

---

## 📞 Support Resources

- **RevenueCat Documentation**: [https://docs.revenuecat.com](https://docs.revenuecat.com)
- **RevenueCat Support**: Available in dashboard
- **iOS Integration Guide**: [https://docs.revenuecat.com/docs/ios](https://docs.revenuecat.com/docs/ios)

---

*This guide is part of the TodoApp development series. Previous: [Firebase Setup Guide](firebase-setup-guide.md)*