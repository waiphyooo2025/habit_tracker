# Habit Tracker User Stories

## Login / Registration

### 1. Account Registration
**Title:**
_As a user, I want to register with my name, username, age, and country so that I can create an account and access the habit tracking features._

**Acceptance Criteria:**
1. User can enter name, username, age, and country on the registration screen.
2. Submitting valid registration details creates the user account and grants access to the app.
3. Required fields are validated before completing registration.
**Priority:** High
**Story Points:** 3
**Notes:**
Due to security constraints, registration credentials may not persist in browser cache after logout.

### 2. Account Login
**Title:**
_As a user, I want to log in using my username and password so that I can access my account and track my habits._
**Acceptance Criteria:**
1. User can enter a username and password on the login screen.
2. Entering valid credentials logs the user into the habit tracking app.
3. User is directed to the homepage after a successful login.
**Priority:** High
**Story Points:** 3
**Notes:**
In restricted environments, login may only work with default credentials after logging out.

### 3. Error Feedback on Login
**Title:**
_As a user, I want to receive a message if I enter the wrong username or password so that I know my login attempt was unsuccessful._
**Acceptance Criteria:**
1. An error message is displayed when an incorrect username or password is submitted.
2. User remains on the login screen after a failed login attempt.
3. Error feedback is clear and easy to understand.
**Priority:** High
**Story Points:** 2
**Notes:**
Avoid exposing sensitive authentication details in error messages.

## Homepage

### 1. View Welcome Message
**Title:**
_As a user, I want to see a personalized welcome message with my name on the homepage, so that I feel recognized and can confirm I am logged into the correct account._
**Acceptance Criteria:**
1. A welcome message displaying the user's name is visible on the homepage.
2. The welcome message updates when the user's name changes.
3. The layout remains clean and readable on mobile screens.
**Priority:** Medium
**Story Points:** 2
**Notes:**
Helps confirm the active user session immediately upon opening the homepage.

### 2. Display Weekly Progress
**Title:**
_As a user, I want to see my daily progress for each habit on the homepage, so that I can easily monitor my progress._
**Acceptance Criteria:**
1. Daily progress indicators are shown for each habit on the homepage.
2. Users can tell which days or habits have been completed.
3. Progress updates dynamically as habits are marked complete.
**Priority:** High
**Story Points:** 4
**Notes:**
Supports quick visual tracking of daily and weekly habit consistency.

### 3. View Completed Habits
**Title:**
_As a user, I want to see a section for completed habits on the homepage, so that I can track what I have already achieved._
**Acceptance Criteria:**
1. A dedicated section or list displays habits marked as completed.
2. Completed habits are clearly distinguishable from pending habits.
3. Users can review completed items without leaving the homepage.
**Priority:** Medium
**Story Points:** 3
**Notes:**
Encourages motivation and provides an immediate overview of daily achievements.

## Menu

### 1. Access Menu Options
**Title:**
_As a user, I want to access a menu with options for configuring my habits, viewing reports, editing my profile, and signing out, so that I can easily navigate to different parts of the app._
**Acceptance Criteria:**
1. A menu button or navigation option is accessible to open the app menu.
2. Options for habits configuration, reports, profile editing, and signing out are clearly listed.
3. The menu opens smoothly without obscuring essential context.
**Priority:** High
**Story Points:** 2
**Notes:**
Acts as the main navigation hub for secondary app sections.

### 2. Navigate to Profile
**Title:**
_As a user, I want to select the profile option from the menu, so that I can view and edit my profile details._
**Acceptance Criteria:**
1. Selecting the profile option in the menu navigates to the profile page.
2. The user's saved profile information loads on the profile screen.
3. User can return to the menu or previous screen easily.
**Priority:** Medium
**Story Points:** 2
**Notes:**
Ensures quick access to personal account settings.

### 3. Navigate to Habits Page
**Title:**
_As a user, I want to access the habits page from the menu, so that I can configure and manage my habits._
**Acceptance Criteria:**
1. Selecting the habits option in the menu opens the habits management screen.
2. Existing habits and controls for adding or managing habits are visible.
3. Navigation works consistently from the menu.
**Priority:** High
**Story Points:** 2
**Notes:**
Central entry point for habit creation, deletion, and customization.

### 4. Sign Out from Menu
**Title:**
_As a user, I want to sign out of my account using an option in the menu, so that I can securely log out when I'm finished using the app._
**Acceptance Criteria:**
1. A sign out option is available in the menu.
2. Selecting sign out ends the current user session and clears session state as required.
3. User is redirected to the login screen after signing out.
**Priority:** High
**Story Points:** 3
**Notes:**
Verify session cleanup and redirection behavior on sign out.
