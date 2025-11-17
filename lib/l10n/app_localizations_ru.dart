// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Трекер Прогресса';

  @override
  String get login => 'Вход';

  @override
  String get email => 'Email';

  @override
  String get password => 'Пароль';

  @override
  String get dontHaveAnAccount => 'Нет аккаунта? Зарегистрируйтесь';

  @override
  String get failedToLogIn => 'Не удалось войти';

  @override
  String get register => 'Регистрация';

  @override
  String get firstName => 'Имя';

  @override
  String get pleaseEnterName => 'Пожалуйста, введите ваше имя';

  @override
  String get enterAValidEmail => 'Введите корректный email';

  @override
  String get passwordTooShort => 'Пароль должен быть не менее 8 символов';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт? Войти';

  @override
  String get registrationSuccessful =>
      'Регистрация прошла успешно! Пожалуйста, войдите.';

  @override
  String get registrationFailed => 'Не удалось зарегистрироваться.';

  @override
  String get navHome => 'Главная';

  @override
  String get navGoals => 'Цели';

  @override
  String get navProfile => 'Профиль';

  @override
  String welcomeUser(String firstName) {
    return 'Добро пожаловать, $firstName!';
  }

  @override
  String get welcome => 'Добро пожаловать!';

  @override
  String get progressSummary => 'Ваш суммарный прогресс';

  @override
  String get totalGoals => 'Всего целей';

  @override
  String get completed => 'Завершено';

  @override
  String get avgProgress => 'Средний прогресс';

  @override
  String get addNewGoal => 'Добавить новую цель';

  @override
  String couldNotLoadData(Object error) {
    return 'Не удалось загрузить данные: $error';
  }

  @override
  String get couldNotLoadQuote => 'Не удалось загрузить цитату.';

  @override
  String get myGoals => 'Мои цели';

  @override
  String get noGoalsYet => 'Целей пока нет. Нажмите \"+\", чтобы добавить!';

  @override
  String failedToLoadGoals(Object error) {
    return 'Не удалось загрузить цели: $error';
  }

  @override
  String get goalDeleted => 'Цель успешно удалена';

  @override
  String failedToDeleteGoal(Object error) {
    return 'Не удалось удалить цель: $error';
  }

  @override
  String get deleteGoal => 'Удалить цель';

  @override
  String get deleteGoalConfirmation =>
      'Вы уверены, что хотите удалить эту цель?';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get progressUpdated => 'Прогресс успешно обновлен!';

  @override
  String failedToUpdateProgress(Object error) {
    return 'Не удалось обновить прогресс: $error';
  }

  @override
  String get targetDate => 'Дата окончания';

  @override
  String get goalTarget => 'Целевое значение';

  @override
  String get updateProgress => 'Обновить прогресс';

  @override
  String get saveProgress => 'Сохранить прогресс';

  @override
  String get editGoal => 'Редактировать цель';

  @override
  String get newGoal => 'Новая цель';

  @override
  String failedToSaveGoal(String error) {
    return 'Не удалось сохранить цель: $error';
  }

  @override
  String get pleaseFillAllFields =>
      'Пожалуйста, заполните все обязательные поля и даты.';

  @override
  String startDateDisplay(String date) {
    return 'Дата начала: $date';
  }

  @override
  String get pleaseEnterTitle => 'Пожалуйста, введите название';

  @override
  String get description => 'Описание';

  @override
  String get goalTargetExample => 'Целевое значение (напр., 100 книг, 50 км)';

  @override
  String get pleaseEnterTargetValue => 'Пожалуйста, введите целевое значение';

  @override
  String get noDateChosen => 'Дата не выбрана!';

  @override
  String targetDateDisplay(String date) {
    return 'Дата окончания: $date';
  }

  @override
  String get chooseDate => 'Выбрать дату';

  @override
  String get profile => 'Профиль';

  @override
  String get overallProgress => 'Общий прогресс';

  @override
  String get noGoalsToTrack => 'Нет целей для отслеживания.';

  @override
  String get couldNotLoadProgress => 'Не удалось загрузить прогресс.';

  @override
  String error(Object error) {
    return 'Ошибка: $error';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get display => 'Отображение';

  @override
  String get darkMode => 'Темная тема';

  @override
  String get theme => 'Тема';

  @override
  String get system => 'Системная';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get language => 'Язык';
}
