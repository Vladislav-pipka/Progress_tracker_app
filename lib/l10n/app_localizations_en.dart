// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Progress Tracker';

  @override
  String get login => 'Login';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get dontHaveAnAccount => 'Don\'t have an account? Register';

  @override
  String get failedToLogIn => 'Failed to log in';

  @override
  String get register => 'Register';

  @override
  String get firstName => 'First Name';

  @override
  String get pleaseEnterName => 'Please enter your name';

  @override
  String get enterAValidEmail => 'Enter a valid email';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get alreadyHaveAccount => 'Already have an account? Login';

  @override
  String get registrationSuccessful =>
      'Registration successful! Please log in.';

  @override
  String get registrationFailed => 'Registration failed.';

  @override
  String get navHome => 'Home';

  @override
  String get navGoals => 'Goals';

  @override
  String get navProfile => 'Profile';

  @override
  String welcomeUser(String firstName) {
    return 'Welcome, $firstName!';
  }

  @override
  String get welcome => 'Welcome!';

  @override
  String get progressSummary => 'Your Progress Summary';

  @override
  String get totalGoals => 'Total Goals';

  @override
  String get completed => 'Completed';

  @override
  String get avgProgress => 'Avg. Progress';

  @override
  String get addNewGoal => 'Add a New Goal';

  @override
  String couldNotLoadData(Object error) {
    return 'Could not load data: $error';
  }

  @override
  String get couldNotLoadQuote => 'Could not load quote.';

  @override
  String get myGoals => 'My Goals';

  @override
  String get noGoalsYet => 'No goals yet. Tap \"+\" to add one!';

  @override
  String failedToLoadGoals(Object error) {
    return 'Failed to load goals: $error';
  }

  @override
  String get goalDeleted => 'Goal deleted successfully';

  @override
  String failedToDeleteGoal(Object error) {
    return 'Failed to delete goal: $error';
  }

  @override
  String get deleteGoal => 'Delete Goal';

  @override
  String get deleteGoalConfirmation =>
      'Are you sure you want to delete this goal?';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get progressUpdated => 'Progress updated successfully!';

  @override
  String failedToUpdateProgress(Object error) {
    return 'Failed to update progress: $error';
  }

  @override
  String get targetDate => 'Target Date';

  @override
  String get goalTarget => 'Goal Target';

  @override
  String get updateProgress => 'Update Progress';

  @override
  String get saveProgress => 'Save Progress';

  @override
  String get editGoal => 'Edit Goal';

  @override
  String get newGoal => 'New Goal';

  @override
  String failedToSaveGoal(String error) {
    return 'Failed to save goal: $error';
  }

  @override
  String get pleaseFillAllFields =>
      'Please fill all required fields and dates.';

  @override
  String startDateDisplay(String date) {
    return 'Start Date: $date';
  }

  @override
  String get pleaseEnterTitle => 'Please enter a title';

  @override
  String get description => 'Description';

  @override
  String get goalTargetExample => 'Goal Target (e.g., 100 books, 50 km)';

  @override
  String get pleaseEnterTargetValue => 'Please enter a target value';

  @override
  String get noDateChosen => 'No date chosen!';

  @override
  String targetDateDisplay(String date) {
    return 'Target Date: $date';
  }

  @override
  String get chooseDate => 'Choose Date';

  @override
  String get profile => 'Profile';

  @override
  String get overallProgress => 'Overall Progress';

  @override
  String get noGoalsToTrack => 'No goals to track.';

  @override
  String get couldNotLoadProgress => 'Could not load progress';

  @override
  String error(Object error) {
    return 'Error: $error';
  }

  @override
  String get settings => 'Settings';

  @override
  String get display => 'Display';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get theme => 'Theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get language => 'Language';
}
