// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Email`
  String get connexionPage1 {
    return Intl.message('Email', name: 'connexionPage1', desc: '', args: []);
  }

  /// `Email is required.`
  String get connexionPage2 {
    return Intl.message(
      'Email is required.',
      name: 'connexionPage2',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email`
  String get connexionPage3 {
    return Intl.message(
      'Invalid email',
      name: 'connexionPage3',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get connexionPage4 {
    return Intl.message('Password', name: 'connexionPage4', desc: '', args: []);
  }

  /// `Password is required.`
  String get connexionPage5 {
    return Intl.message(
      'Password is required.',
      name: 'connexionPage5',
      desc: '',
      args: [],
    );
  }

  /// `Invalid password`
  String get connexionPage6 {
    return Intl.message(
      'Invalid password',
      name: 'connexionPage6',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get connexionPage7 {
    return Intl.message(
      'Forgot password?',
      name: 'connexionPage7',
      desc: '',
      args: [],
    );
  }

  /// `password`
  String get connexionPage8 {
    return Intl.message('password', name: 'connexionPage8', desc: '', args: []);
  }

  /// `This email is already in use. Please sign in instead.`
  String get connexionPage9 {
    return Intl.message(
      'This email is already in use. Please sign in instead.',
      name: 'connexionPage9',
      desc: '',
      args: [],
    );
  }

  /// `The email address is not valid.`
  String get connexionPage10 {
    return Intl.message(
      'The email address is not valid.',
      name: 'connexionPage10',
      desc: '',
      args: [],
    );
  }

  /// `Password is too weak (6 characters minimum).`
  String get connexionPage11 {
    return Intl.message(
      'Password is too weak (6 characters minimum).',
      name: 'connexionPage11',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email or password`
  String get connexionPage12 {
    return Intl.message(
      'Invalid email or password',
      name: 'connexionPage12',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email`
  String get connexionPage13 {
    return Intl.message(
      'Invalid email',
      name: 'connexionPage13',
      desc: '',
      args: [],
    );
  }

  /// `Invalid password`
  String get connexionPage14 {
    return Intl.message(
      'Invalid password',
      name: 'connexionPage14',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back`
  String get connexionPage15 {
    return Intl.message(
      'Welcome back',
      name: 'connexionPage15',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to track your expenses.`
  String get connexionPage16 {
    return Intl.message(
      'Sign in to track your expenses.',
      name: 'connexionPage16',
      desc: '',
      args: [],
    );
  }

  /// `Create your account to track your expenses.`
  String get connexionPage17 {
    return Intl.message(
      'Create your account to track your expenses.',
      name: 'connexionPage17',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get connexionPage18 {
    return Intl.message('Sign in', name: 'connexionPage18', desc: '', args: []);
  }

  /// `Create an account`
  String get connexionPage19 {
    return Intl.message(
      'Create an account',
      name: 'connexionPage19',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get connexionPage20 {
    return Intl.message('Sign in', name: 'connexionPage20', desc: '', args: []);
  }

  /// `Create your account`
  String get connexionPage21 {
    return Intl.message(
      'Create your account',
      name: 'connexionPage21',
      desc: '',
      args: [],
    );
  }

  /// `Email address`
  String get connexionPage22 {
    return Intl.message(
      'Email address',
      name: 'connexionPage22',
      desc: '',
      args: [],
    );
  }

  /// `Check your inbox, then change your password.`
  String get forgetPasswordPage1 {
    return Intl.message(
      'Check your inbox, then change your password.',
      name: 'forgetPasswordPage1',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password`
  String get forgetPasswordPage2 {
    return Intl.message(
      'Forgot password',
      name: 'forgetPasswordPage2',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get forgetPasswordPage3 {
    return Intl.message(
      'Enter your email',
      name: 'forgetPasswordPage3',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get forgetPasswordPage4 {
    return Intl.message(
      'Send',
      name: 'forgetPasswordPage4',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get InscriptionPage1 {
    return Intl.message('Name', name: 'InscriptionPage1', desc: '', args: []);
  }

  /// `Enter your name`
  String get InscriptionPage2 {
    return Intl.message(
      'Enter your name',
      name: 'InscriptionPage2',
      desc: '',
      args: [],
    );
  }

  /// `Name is required.`
  String get InscriptionPage3 {
    return Intl.message(
      'Name is required.',
      name: 'InscriptionPage3',
      desc: '',
      args: [],
    );
  }

  /// `Please answer these questions`
  String get questionPage1 {
    return Intl.message(
      'Please answer these questions',
      name: 'questionPage1',
      desc: '',
      args: [],
    );
  }

  /// `2 quick questions, under a minute.`
  String get questionPage2 {
    return Intl.message(
      '2 quick questions, under a minute.',
      name: 'questionPage2',
      desc: '',
      args: [],
    );
  }

  /// `What is your main currency?`
  String get questionPage3 {
    return Intl.message(
      'What is your main currency?',
      name: 'questionPage3',
      desc: '',
      args: [],
    );
  }

  /// `It will be used for all your amounts.`
  String get questionPage4 {
    return Intl.message(
      'It will be used for all your amounts.',
      name: 'questionPage4',
      desc: '',
      args: [],
    );
  }

  /// `your max budget`
  String get questionPage11 {
    return Intl.message(
      'your max budget',
      name: 'questionPage11',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get questionPage5 {
    return Intl.message('Search', name: 'questionPage5', desc: '', args: []);
  }

  /// `Change currency`
  String get questionPage6 {
    return Intl.message(
      'Change currency',
      name: 'questionPage6',
      desc: '',
      args: [],
    );
  }

  /// `What is your maximum monthly budget?`
  String get questionPage7 {
    return Intl.message(
      'What is your maximum monthly budget?',
      name: 'questionPage7',
      desc: '',
      args: [],
    );
  }

  /// `You can change it at any time.`
  String get questionPage8 {
    return Intl.message(
      'You can change it at any time.',
      name: 'questionPage8',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get questionPage9 {
    return Intl.message('Finish', name: 'questionPage9', desc: '', args: []);
  }

  /// `Continue`
  String get questionPage10 {
    return Intl.message('Continue', name: 'questionPage10', desc: '', args: []);
  }

  /// `Hello`
  String get homePage1 {
    return Intl.message('Hello', name: 'homePage1', desc: '', args: []);
  }

  /// `Stay on budget`
  String get homePage2 {
    return Intl.message(
      'Stay on budget',
      name: 'homePage2',
      desc: '',
      args: [],
    );
  }

  /// `Spent`
  String get homePage3 {
    return Intl.message('Spent', name: 'homePage3', desc: '', args: []);
  }

  /// `Budget`
  String get homePage4 {
    return Intl.message('Budget', name: 'homePage4', desc: '', args: []);
  }

  /// `Latest expenses`
  String get homePage5 {
    return Intl.message(
      'Latest expenses',
      name: 'homePage5',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get homePage6 {
    return Intl.message('See all', name: 'homePage6', desc: '', args: []);
  }

  /// `No expenses this month.`
  String get homePage7 {
    return Intl.message(
      'No expenses this month.',
      name: 'homePage7',
      desc: '',
      args: [],
    );
  }

  /// `No note`
  String get homePage8 {
    return Intl.message('No note', name: 'homePage8', desc: '', args: []);
  }

  /// `All expenses`
  String get allExpenses {
    return Intl.message(
      'All expenses',
      name: 'allExpenses',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get profilPage1 {
    return Intl.message('Language', name: 'profilPage1', desc: '', args: []);
  }

  /// `French`
  String get profilPage2 {
    return Intl.message('French', name: 'profilPage2', desc: '', args: []);
  }

  /// `English`
  String get profilPage3 {
    return Intl.message('English', name: 'profilPage3', desc: '', args: []);
  }

  /// `Profile`
  String get profilPage4 {
    return Intl.message('Profile', name: 'profilPage4', desc: '', args: []);
  }

  /// `CURRENCY`
  String get profilPage5 {
    return Intl.message('CURRENCY', name: 'profilPage5', desc: '', args: []);
  }

  /// `Main currency`
  String get profilPage6 {
    return Intl.message(
      'Main currency',
      name: 'profilPage6',
      desc: '',
      args: [],
    );
  }

  /// `PREFERENCES`
  String get profilPage7 {
    return Intl.message('PREFERENCES', name: 'profilPage7', desc: '', args: []);
  }

  /// `Notifications`
  String get profilPage8 {
    return Intl.message(
      'Notifications',
      name: 'profilPage8',
      desc: '',
      args: [],
    );
  }

  /// `Alert when you exceed your budget`
  String get profilPage9 {
    return Intl.message(
      'Alert when you exceed your budget',
      name: 'profilPage9',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get profilPage10 {
    return Intl.message('Language', name: 'profilPage10', desc: '', args: []);
  }

  /// `Sign out`
  String get profilPage11 {
    return Intl.message('Sign out', name: 'profilPage11', desc: '', args: []);
  }

  /// `Version`
  String get profilPage12 {
    return Intl.message('Version', name: 'profilPage12', desc: '', args: []);
  }

  /// `Edit profile`
  String get profilPage13 {
    return Intl.message(
      'Edit profile',
      name: 'profilPage13',
      desc: '',
      args: [],
    );
  }

  /// `Enter the new maximum budget`
  String get profilPage14 {
    return Intl.message(
      'Enter the new maximum budget',
      name: 'profilPage14',
      desc: '',
      args: [],
    );
  }

  /// `Enter your budget`
  String get profilPage15 {
    return Intl.message(
      'Enter your budget',
      name: 'profilPage15',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get profilPage16 {
    return Intl.message('Save', name: 'profilPage16', desc: '', args: []);
  }

  /// `New expense`
  String get depensePage1 {
    return Intl.message(
      'New expense',
      name: 'depensePage1',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the amount`
  String get depensePage2 {
    return Intl.message(
      'Please enter the amount',
      name: 'depensePage2',
      desc: '',
      args: [],
    );
  }

  /// `Please add a valid amount`
  String get depensePage3 {
    return Intl.message(
      'Please add a valid amount',
      name: 'depensePage3',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get depensePage4 {
    return Intl.message('Category', name: 'depensePage4', desc: '', args: []);
  }

  /// `Note (optional)`
  String get depensePage5 {
    return Intl.message(
      'Note (optional)',
      name: 'depensePage5',
      desc: '',
      args: [],
    );
  }

  /// `E.g. lunch`
  String get depensePage6 {
    return Intl.message('E.g. lunch', name: 'depensePage6', desc: '', args: []);
  }

  /// `You will be over your budget by`
  String get depensePage7 {
    return Intl.message(
      'You will be over your budget by',
      name: 'depensePage7',
      desc: '',
      args: [],
    );
  }

  /// `You will have`
  String get depensePage8 {
    return Intl.message(
      'You will have',
      name: 'depensePage8',
      desc: '',
      args: [],
    );
  }

  /// `left this month`
  String get depensePage9 {
    return Intl.message(
      'left this month',
      name: 'depensePage9',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get depensePage10 {
    return Intl.message('Save', name: 'depensePage10', desc: '', args: []);
  }

  /// `The expense was added successfully`
  String get depensePage11 {
    return Intl.message(
      'The expense was added successfully',
      name: 'depensePage11',
      desc: '',
      args: [],
    );
  }

  /// `this month`
  String get depensePage12 {
    return Intl.message(
      'this month',
      name: 'depensePage12',
      desc: '',
      args: [],
    );
  }

  /// `Budget must be greater than 0.`
  String get budgetError {
    return Intl.message(
      'Budget must be greater than 0.',
      name: 'budgetError',
      desc: '',
      args: [],
    );
  }

  /// `Total spent`
  String get totalSpent {
    return Intl.message('Total spent', name: 'totalSpent', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `History`
  String get history {
    return Intl.message('History', name: 'history', desc: '', args: []);
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `See all`
  String get seeAll {
    return Intl.message('See all', name: 'seeAll', desc: '', args: []);
  }

  /// `Show less`
  String get showLess {
    return Intl.message('Show less', name: 'showLess', desc: '', args: []);
  }

  /// `Get Started`
  String get start {
    return Intl.message('Get Started', name: 'start', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Take control of your money`
  String get onboardingTitle1 {
    return Intl.message(
      'Take control of your money',
      name: 'onboardingTitle1',
      desc: '',
      args: [],
    );
  }

  /// `Track every expense in seconds and finally see where your budget goes.`
  String get onboardingDescription1 {
    return Intl.message(
      'Track every expense in seconds and finally see where your budget goes.',
      name: 'onboardingDescription1',
      desc: '',
      args: [],
    );
  }

  /// `See where your money goes`
  String get onboardingTitle2 {
    return Intl.message(
      'See where your money goes',
      name: 'onboardingTitle2',
      desc: '',
      args: [],
    );
  }

  /// `Discover your spending habits with simple statistics and clear charts.`
  String get onboardingDescription2 {
    return Intl.message(
      'Discover your spending habits with simple statistics and clear charts.',
      name: 'onboardingDescription2',
      desc: '',
      args: [],
    );
  }

  /// `Travel`
  String get goalCategoryTravel {
    return Intl.message(
      'Travel',
      name: 'goalCategoryTravel',
      desc: '',
      args: [],
    );
  }

  /// `Shopping`
  String get goalCategoryPurchase {
    return Intl.message(
      'Shopping',
      name: 'goalCategoryPurchase',
      desc: '',
      args: [],
    );
  }

  /// `Emergency`
  String get goalCategoryEmergency {
    return Intl.message(
      'Emergency',
      name: 'goalCategoryEmergency',
      desc: '',
      args: [],
    );
  }

  /// `Others`
  String get goalCategoryOthers {
    return Intl.message(
      'Others',
      name: 'goalCategoryOthers',
      desc: '',
      args: [],
    );
  }

  /// `Leisure`
  String get expenseCategoryOutings {
    return Intl.message(
      'Leisure',
      name: 'expenseCategoryOutings',
      desc: '',
      args: [],
    );
  }

  /// `Studies`
  String get expenseCategoryStudies {
    return Intl.message(
      'Studies',
      name: 'expenseCategoryStudies',
      desc: '',
      args: [],
    );
  }

  /// `Restaurant`
  String get expenseCategoryRestaurant {
    return Intl.message(
      'Restaurant',
      name: 'expenseCategoryRestaurant',
      desc: '',
      args: [],
    );
  }

  /// `Transport`
  String get expenseCategoryTransport {
    return Intl.message(
      'Transport',
      name: 'expenseCategoryTransport',
      desc: '',
      args: [],
    );
  }

  /// `Health`
  String get expenseCategoryHealth {
    return Intl.message(
      'Health',
      name: 'expenseCategoryHealth',
      desc: '',
      args: [],
    );
  }

  /// `Sport`
  String get expenseCategorySport {
    return Intl.message(
      'Sport',
      name: 'expenseCategorySport',
      desc: '',
      args: [],
    );
  }

  /// `Others`
  String get expenseCategoryOthers {
    return Intl.message(
      'Others',
      name: 'expenseCategoryOthers',
      desc: '',
      args: [],
    );
  }

  /// `New Goal`
  String get new_objective {
    return Intl.message('New Goal', name: 'new_objective', desc: '', args: []);
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Target Amount`
  String get target_amount {
    return Intl.message(
      'Target Amount',
      name: 'target_amount',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Amount`
  String get invalid_amount {
    return Intl.message(
      'Invalid Amount',
      name: 'invalid_amount',
      desc: '',
      args: [],
    );
  }

  /// `Amount must be greater than 0`
  String get amount_must_be_greater_than_zero {
    return Intl.message(
      'Amount must be greater than 0',
      name: 'amount_must_be_greater_than_zero',
      desc: '',
      args: [],
    );
  }

  /// `Enter Amount`
  String get enter_amount {
    return Intl.message(
      'Enter Amount',
      name: 'enter_amount',
      desc: '',
      args: [],
    );
  }

  /// `Please select a deadline`
  String get choose_deadline {
    return Intl.message(
      'Please select a deadline',
      name: 'choose_deadline',
      desc: '',
      args: [],
    );
  }

  /// `Add Goal`
  String get add_objective {
    return Intl.message('Add Goal', name: 'add_objective', desc: '', args: []);
  }

  /// `No active goals at the moment`
  String get no_active_objectives {
    return Intl.message(
      'No active goals at the moment',
      name: 'no_active_objectives',
      desc: '',
      args: [],
    );
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `months`
  String get months {
    return Intl.message('months', name: 'months', desc: '', args: []);
  }

  /// `Payments`
  String get installments {
    return Intl.message('Payments', name: 'installments', desc: '', args: []);
  }

  /// `In Advance`
  String get in_advance {
    return Intl.message('In Advance', name: 'in_advance', desc: '', args: []);
  }

  /// `Created On`
  String get created_on {
    return Intl.message('Created On', name: 'created_on', desc: '', args: []);
  }

  /// `Achieved On`
  String get achieved_on {
    return Intl.message('Achieved On', name: 'achieved_on', desc: '', args: []);
  }

  /// `Deadline`
  String get deadline {
    return Intl.message('Deadline', name: 'deadline', desc: '', args: []);
  }

  /// `Payment History`
  String get payment_history {
    return Intl.message(
      'Payment History',
      name: 'payment_history',
      desc: '',
      args: [],
    );
  }

  /// `No Payments`
  String get no_payments {
    return Intl.message('No Payments', name: 'no_payments', desc: '', args: []);
  }

  /// `Delete Goal?`
  String get delete_objective_confirmation {
    return Intl.message(
      'Delete Goal?',
      name: 'delete_objective_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this goal?`
  String get delete_objective_message {
    return Intl.message(
      'Are you sure you want to delete this goal?',
      name: 'delete_objective_message',
      desc: '',
      args: [],
    );
  }

  /// `Delete Goal`
  String get delete_objective {
    return Intl.message(
      'Delete Goal',
      name: 'delete_objective',
      desc: '',
      args: [],
    );
  }

  /// `No completed goals at the moment`
  String get no_completed_objectives {
    return Intl.message(
      'No completed goals at the moment',
      name: 'no_completed_objectives',
      desc: '',
      args: [],
    );
  }

  /// `Achieved On`
  String get achieved {
    return Intl.message('Achieved On', name: 'achieved', desc: '', args: []);
  }

  /// `Goal Achieved!`
  String get objective_achieved {
    return Intl.message(
      'Goal Achieved!',
      name: 'objective_achieved',
      desc: '',
      args: [],
    );
  }

  /// `You have saved`
  String get you_saved {
    return Intl.message(
      'You have saved',
      name: 'you_saved',
      desc: '',
      args: [],
    );
  }

  /// `Congratulations!`
  String get congratulations {
    return Intl.message(
      'Congratulations!',
      name: 'congratulations',
      desc: '',
      args: [],
    );
  }

  /// `days`
  String get days {
    return Intl.message('days', name: 'days', desc: '', args: []);
  }

  /// `View My Goals`
  String get view_my_objectives {
    return Intl.message(
      'View My Goals',
      name: 'view_my_objectives',
      desc: '',
      args: [],
    );
  }

  /// `Create a New Goal`
  String get create_new_objective {
    return Intl.message(
      'Create a New Goal',
      name: 'create_new_objective',
      desc: '',
      args: [],
    );
  }

  /// `Amount Not Added`
  String get amount_not_added {
    return Intl.message(
      'Amount Not Added',
      name: 'amount_not_added',
      desc: '',
      args: [],
    );
  }

  /// `Add Money`
  String get add_money {
    return Intl.message('Add Money', name: 'add_money', desc: '', args: []);
  }

  /// `Goal`
  String get objective {
    return Intl.message('Goal', name: 'objective', desc: '', args: []);
  }

  /// `Remaining`
  String get remaining {
    return Intl.message('Remaining', name: 'remaining', desc: '', args: []);
  }

  /// `I recommend adding`
  String get i_recommend_adding {
    return Intl.message(
      'I recommend adding',
      name: 'i_recommend_adding',
      desc: '',
      args: [],
    );
  }

  /// `every 5 days`
  String get every_5_days {
    return Intl.message(
      'every 5 days',
      name: 'every_5_days',
      desc: '',
      args: [],
    );
  }

  /// `My Goals`
  String get my_objectives {
    return Intl.message('My Goals', name: 'my_objectives', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Overdue`
  String get overdue {
    return Intl.message('Overdue', name: 'overdue', desc: '', args: []);
  }

  /// `On Track`
  String get on_track {
    return Intl.message('On Track', name: 'on_track', desc: '', args: []);
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Note`
  String get note {
    return Intl.message('Note', name: 'note', desc: '', args: []);
  }

  /// `No note`
  String get no_note {
    return Intl.message('No note', name: 'no_note', desc: '', args: []);
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Delete Expense?`
  String get delete_expense_confirmation {
    return Intl.message(
      'Delete Expense?',
      name: 'delete_expense_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this expense?`
  String get delete_expense_message {
    return Intl.message(
      'Are you sure you want to delete this expense?',
      name: 'delete_expense_message',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Edit Expense`
  String get edit_expense {
    return Intl.message(
      'Edit Expense',
      name: 'edit_expense',
      desc: '',
      args: [],
    );
  }

  /// `Amount Added`
  String get amount_added {
    return Intl.message(
      'Amount Added',
      name: 'amount_added',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `NOTIFY ME WHEN...`
  String get notify_me_when {
    return Intl.message(
      'NOTIFY ME WHEN...',
      name: 'notify_me_when',
      desc: '',
      args: [],
    );
  }

  /// `I've used 80% of my budget`
  String get budget_80_percent {
    return Intl.message(
      'I\'ve used 80% of my budget',
      name: 'budget_80_percent',
      desc: '',
      args: [],
    );
  }

  /// `Enable by default`
  String get enable_by_default {
    return Intl.message(
      'Enable by default',
      name: 'enable_by_default',
      desc: '',
      args: [],
    );
  }

  /// `I've exceeded my budget`
  String get budget_exceeded {
    return Intl.message(
      'I\'ve exceeded my budget',
      name: 'budget_exceeded',
      desc: '',
      args: [],
    );
  }

  /// `I've used 70% of my budget`
  String get budget_70_percent {
    return Intl.message(
      'I\'ve used 70% of my budget',
      name: 'budget_70_percent',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 350 € out of 500 €`
  String get budget_example_70 {
    return Intl.message(
      'e.g. 350 € out of 500 €',
      name: 'budget_example_70',
      desc: '',
      args: [],
    );
  }

  /// `I've used 50% of my budget`
  String get budget_50_percent {
    return Intl.message(
      'I\'ve used 50% of my budget',
      name: 'budget_50_percent',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 250 € out of 500 €`
  String get budget_example_50 {
    return Intl.message(
      'e.g. 250 € out of 500 €',
      name: 'budget_example_50',
      desc: '',
      args: [],
    );
  }

  /// `Please make sure notifications are enabled.`
  String get notification_permission_message {
    return Intl.message(
      'Please make sure notifications are enabled.',
      name: 'notification_permission_message',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get appearance {
    return Intl.message('Appearance', name: 'appearance', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Eye Comfort`
  String get eye_comfort {
    return Intl.message('Eye Comfort', name: 'eye_comfort', desc: '', args: []);
  }

  /// `Automatic`
  String get automatic {
    return Intl.message('Automatic', name: 'automatic', desc: '', args: []);
  }

  /// `Follow system settings`
  String get follow_system {
    return Intl.message(
      'Follow system settings',
      name: 'follow_system',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Delete my account?`
  String get delete_account_confirmation {
    return Intl.message(
      'Delete my account?',
      name: 'delete_account_confirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get delete_account_message {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'delete_account_message',
      desc: '',
      args: [],
    );
  }

  /// `No history for this month`
  String get no_history_this_month {
    return Intl.message(
      'No history for this month',
      name: 'no_history_this_month',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get inProgress {
    return Intl.message('In Progress', name: 'inProgress', desc: '', args: []);
  }

  /// `Achieved`
  String get achieved2 {
    return Intl.message('Achieved', name: 'achieved2', desc: '', args: []);
  }

  /// `E.g. Summer Vacation`
  String get goalExample {
    return Intl.message(
      'E.g. Summer Vacation',
      name: 'goalExample',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'fr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
