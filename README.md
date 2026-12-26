# goloden_app (Flutter)

Приложение профиля и отчётов по замерам на Flutter и Dart (компонентный подход, flex-вёрстка, без жёстких размеров и `Positioned`).

## Экраны

- **Профиль (`ProfileScreen`)**: заголовок «Алёна Водонаева», карточка «Цели» с векторными топографическими линиями (`CustomPainter`), кликабельная карточка **«Мои отчёты»** (передаёт список отчётов и обновляет счётчик), меню аккаунта («Оплата продлений», «Подтвердить номер телефона», «Помощь», «Выйти из аккаунта») и версия сборки.
- **Мои отчёты (`ReportsScreen`)**: кнопка возврата, карточка «Результат за всё время», список отчётов с индикатором динамики веса (вниз/вверх), датой и замерами (`т` / `б` / `н`), а также кнопка **«Добавить отчёт»** с формой ввода нового замера.

## Структура `lib/`

- `lib/main.dart` — точка входа и тема
- `lib/theme/app_theme.dart` — цветовая палитра, отступы, радиусы и стили текста
- `lib/models/body_report.dart` — модель отчёта и форматирование чисел
- `lib/data/mock_reports.dart` — тестовые отчёты
- `lib/widgets/` — переиспользуемые компоненты (`ContourPainter`, `GoalsCard`, `ReportsEntryCard`, `ProfileMenuCard`, `ResultSummaryCard`, `ReportRow`, `OrangeButton`, `AddReportSheet`)
- `lib/screens/` — экраны `ProfileScreen` и `ReportsScreen`

## Запуск

```bash
flutter pub get
flutter run
```
(для веба: `flutter run -d chrome`, для тестов: `flutter test`)
