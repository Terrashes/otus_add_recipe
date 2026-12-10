# Otus Food

Учебная страница списка рецептов на Flutter. В прокручиваемом списке для каждого блюда показаны фотография, название и время приготовления.

## Запуск

Установите Flutter с Dart 3.12.2 или новее в пределах Dart 3. Затем из корня проекта выполните:

```sh
flutter pub get
flutter run -d chrome
```

Для запуска на Android выберите подключённое устройство или эмулятор из `flutter devices`.

## Данные

`RecipeManager.getRecipes()` возвращает семь локальных рецептов. Модель использует поля `id`, `name`, `duration` и `photo` из схемы Food API 0.2.0. Фотографии включены в приложение, поэтому каталог работает без запросов к серверу. [Схема Food API](https://app.swaggerhub.com/apis/dzolotov/foodapi/0.2.0)

## Проверки

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```
