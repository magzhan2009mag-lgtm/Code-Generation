# Генерация кода (Freezed)

Раздел 15 курса «Изучаем Flutter».

| Урок | Проект | Что внутри |
|---|---|---|
| Работа с пакетом Freezed | [freezed_basics](freezed_basics) | data-классы `User`, `Address`: `copyWith`, `==`, `toString`, `fromJson` / `toJson`, `@Default`, `@JsonKey`, свой геттер через `const User._()` |
| Работа с BLoC и Freezed | [bloc_freezed](bloc_freezed) | события и состояния — sealed-классы Freezed, в UI `switch` по состояниям (pattern matching) |
| Приложение «Rick and Morty. Найди персонажа» | [rick_and_morty_find](rick_and_morty_find) | поиск с задержкой (debounce), модели Freezed + json_serializable, `HydratedBloc` (сохраняет последний поиск), `BlocObserver`, страницы результатов |

## Важно: сначала генерация

Файлы `*.freezed.dart` и `*.g.dart` создаёт `build_runner`. Без них проект не соберётся:

```
cd "Code Generation/freezed_basics"
flutter pub get
dart run build_runner build -d
flutter run
```

Во время разработки удобно запускать `dart run build_runner watch -d`: файлы пересоздаются при каждом сохранении.

Версии: freezed 3.x (классы объявляются как `abstract class` или `sealed class`, вместо `when` / `map` — обычный `switch`).
