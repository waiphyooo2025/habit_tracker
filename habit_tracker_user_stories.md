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

## Profile Page

### 1. View Personal Information
**Title:**
_As a user, I want to view my saved name, username, age, and country on my profile page, so that I can see the details I provided during registration._
**Acceptance Criteria:**
1. Saved name, username, age, and country are displayed on the profile page.
2. Profile details match the information entered during registration or previous updates.
3. Missing or empty fields are handled gracefully without errors.
**Priority:** Medium
**Story Points:** 2
**Notes:**
Displays personal information clearly in a read-friendly layout.

### 2. Edit Personal Information
**Title:**
_As a user, I want to update my name, username, age, and country on my profile page, so that I can keep my information up to date._
**Acceptance Criteria:**
1. Input fields or controls allow editing name, username, age, and country.
2. Invalid inputs (such as invalid age format or blank required fields) show clear validation feedback.
3. Users can edit fields smoothly on mobile devices.
**Priority:** Medium
**Story Points:** 3
**Notes:**
Validate user input before allowing save submission.

### 3. Save Updated Information
**Title:**
_As a user, I want the changes I make to my profile to be saved, so that my updated details are stored and reflected throughout the app._
**Acceptance Criteria:**
1. Saving profile edits stores the updated name, username, age, and country.
2. A confirmation message or visual indicator confirms changes were saved.
3. Updated values remain visible when revisiting the profile page during the session.
**Priority:** High
**Story Points:** 3
**Notes:**
Ensure state/storage updates cleanly without losing unchanged fields.

### 4. Update Name in Header
**Title:**
_As a user, I want my updated name to be displayed in the app's header after I change it in the profile, so that my changes are immediately visible._
**Acceptance Criteria:**
1. Changing the user's name on the profile page updates the header display immediately.
2. The updated name stays consistent across screens showing the header.
3. No manual app restart is required to see the updated name.
**Priority:** Medium
**Story Points:** 2
**Notes:**
Reflects real-time state updates across the UI.

## Habits Page

### 1. Add a New Habit
**Title:**
_As a user, I want to add new habits on the details configuration page so that I can manage and update my habits as needed._
**Acceptance Criteria:**
1. User can access the option to add a new habit on the details configuration / habits page.
2. User can enter the habit details and save the new habit.
3. The newly added habit appears in the user's habit list.
**Priority:** High
**Story Points:** 3
**Notes:**
Ensure newly created habits are available for tracking and progress updates.

### 2. Delete a Habit
**Title:**
_As a user, I want to delete existing habits so that I can keep my habits up to date._
**Acceptance Criteria:**
1. User can select an option to delete an existing habit.
2. A confirmation or clear action prevents accidental deletion where appropriate.
3. Deleted habits are removed from the habit list and no longer appear as active habits.
**Priority:** Medium
**Story Points:** 2
**Notes:**
Verify that removing a habit updates the list and related views cleanly.

### 3. Personalize a Habit with Color
**Title:**
_As a user, I want to assign a specific color to each habit to make it personal to me._
**Acceptance Criteria:**
1. User can choose or assign a color when creating or editing a habit.
2. The selected color is displayed on the habit item.
3. Color personalization remains consistent across habit views.
**Priority:** Low
**Story Points:** 2
**Notes:**
Enhances visual differentiation and personal customization for each habit.

## Reports Page

### 1. View Weekly Reports
**Title:**
_As a user, I want to see a report of my weekly habit progress so that I can understand how well I am maintaining my habits._
**Acceptance Criteria:**
1. A weekly habit progress report is accessible on the reports page.
2. Summary information shows how consistently habits were maintained across the week.
3. Report data reflects current habit tracking records accurately.
**Priority:** Medium
**Story Points:** 3
**Notes:**
Helps users review overall weekly consistency at a glance.

### 2. Visualize Completed Habits
**Title:**
_As a user, I want to see a chart of my completed habits for each day of the week so that I can quickly identify trends in my progress._
**Acceptance Criteria:**
1. A visual chart displays completed habits broken down by each day of the week.
2. Daily counts or progress values are clear and easy to read on mobile screens.
3. Chart updates when habit completion statuses change.
**Priority:** Medium
**Story Points:** 4
**Notes:**
Visual trend indicators make patterns across days easier to spot.

### 3. View All Habits
**Title:**
_As a user, I want to see both completed and incomplete habits in my report so that I have a comprehensive view of my habit tracking performance._
**Acceptance Criteria:**
1. The report lists or displays both completed and incomplete habits.
2. Completed and incomplete states are clearly distinguished.
3. Users can review full habit performance without missing uncompleted items.
**Priority:** High
**Story Points:** 3
**Notes:**
Provides a balanced view of accomplishments and remaining habits.

## Notifications Page

### 1. Enable/Disable Notifications
**Title:**
_As a user, I want to be able to enable or disable notifications for the app, so that I can choose whether or not to receive reminders for my habits._
**Acceptance Criteria:**
1. A toggle or setting allows enabling and disabling app notifications.
2. Disabling notifications stops habit reminder alerts from being triggered.
3. The current notification state is clearly shown to the user.
**Priority:** High
**Story Points:** 2
**Notes:**
Respects user preference and system notification permissions where applicable.

### 2. Add Habits for Notifications
**Title:**
_As a user, I want to select specific habits to receive notifications for, so that I only get reminders for the habits I am actively working on._
**Acceptance Criteria:**
1. User can view a list of habits and select which ones should trigger notifications.
2. Selected habits are saved for notification reminders.
3. Unselected habits do not send reminder notifications.
**Priority:** Medium
**Story Points:** 3
**Notes:**
Prevents alert fatigue by focusing reminders on active habits.

### 3. Set Notification Times
**Title:**
_As a user, I want to have the option to receive notifications three times a day (morning, afternoon, evening) for all selected habits, so that I get timely reminders throughout the day to complete my habits._
**Acceptance Criteria:**
1. User can configure or select morning, afternoon, and evening reminder options for selected habits.
2. Notifications align with the chosen time-of-day slots.
3. Time preferences can be updated anytime from the notifications settings.
**Priority:** Medium
**Story Points:** 3
**Notes:**
Ensure time slot labels and schedules are clear on mobile screens.

## Persistent Data

### 1. Persist Authentication State Across Sessions
**Title:**
_As a user, I want my login state to persist across app sessions so that I do not have to log in repeatedly._
**Acceptance Criteria:**
1. User session or authentication state is stored locally after a successful login.
2. Reopening the app keeps the user logged in when the session is valid.
3. Logging out clears the stored session state properly.
**Priority:** High
**Story Points:** 3
**Notes:**
Store session tokens or credentials securely rather than plain text.

### 2. Persist User Preferences and Settings
**Title:**
_As a user, I want my theme, language, and display preferences to remain saved so that my app experience stays consistent._
**Acceptance Criteria:**
1. Selected preferences (such as theme, language, or reminder settings) are saved locally.
2. Saved preferences load automatically when the app restarts.
3. Changing preferences updates the stored values immediately.
**Priority:** Medium
**Story Points:** 3
**Notes:**
Ensures configuration choices are not lost when closing or refreshing the app.

### 3. Persist Habit Tracking Records
**Title:**
_As a user, I want my habit entries and completion history to be saved persistently so that my progress is never lost._
**Acceptance Criteria:**
1. Created habits and daily completion statuses are stored in persistent storage.
2. Habit lists, colors, and progress records remain intact after restarting the app.
3. Deleting or updating a habit updates the stored data cleanly.
**Priority:** High
**Story Points:** 4
**Notes:**
Handles offline persistence and prevents accidental data loss.

## External API

### 1. Fetch External Motivational or Insight Content
**Title:**
_As a user, I want to view daily tips or motivational quotes fetched from an external API so that I stay encouraged to build my habits._
**Acceptance Criteria:**
1. The app requests and displays content from the configured external API endpoint.
2. Fetched content renders cleanly in the UI with proper formatting.
3. Relevant metadata or source attribution is shown if provided by the API.
**Priority:** Low
**Story Points:** 3
**Notes:**
Cache responses when possible to reduce network calls and support offline viewing.

### 2. Sync Data with Remote Backend API
**Title:**
_As a user, I want my habit data to sync with a remote API so that my progress is backed up and accessible._
**Acceptance Criteria:**
1. Habit creation, updates, and completion states can be sent to or retrieved from the API.
2. Successful sync updates the local view and confirms the latest state.
3. Duplicate or conflicting updates are handled safely.
**Priority:** High
**Story Points:** 5
**Notes:**
Verify authentication headers and payload structure for API requests.

### 3. Handle API and Network Errors Gracefully
**Title:**
_As a user, I want to see a clear message when network or API requests fail so that I understand why data could not be loaded or synced._
**Acceptance Criteria:**
1. A friendly error message or retry option is shown when the API is unreachable or returns an error.
2. The app does not crash when network connectivity is lost or a request times out.
3. Users can retry the action once the connection is restored.
**Priority:** High
**Story Points:** 3
**Notes:**
Avoid exposing raw stack traces or sensitive server details to the user.
