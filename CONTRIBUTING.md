# Как работать с репозиторием Chronos

Полное описание процесса приведено в документе «Регламент процесса разработки и ввода в эксплуатацию».

## Порядок работы над задачей

1. Работа начинается с issue (шаблоны: PBI, Bug, Test case, Problem, Запрос на изменение).
2. Ветка создаётся от `main`: `feature/<N>-<кратко>` или `bugfix/<N>-<кратко>`, где N — номер issue.
3. Коммиты оформляются по Conventional Commits: `тип(область): описание (#N)`.
   Типы: `feat`, `fix`, `docs`, `test`, `refactor`, `ci`, `chore`, `db`.
4. Изменение попадает в `main` только через pull request с зелёным CI. Слияние методом squash.
5. Pull request закрывает issue ключевым словом `Closes #N`.

## Статусы карточек

New → Approved → Committed → Утверждено QA → Done.

## Версии

Семантическое версионирование MAJOR.MINOR.PATCH+BUILD, источник номера — поле `version` в `pubspec.yaml`.
Выпуски делаются из веток `release/<MAJOR.MINOR>`, тег — `vMAJOR.MINOR.PATCH`.

## Схема данных

Любое изменение схемы SQLite оформляется миграцией, тестом миграции и записью в CHANGELOG (метка `db-schema`).

## Definition of Done

См. чек-лист в шаблоне pull request.
