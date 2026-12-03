# LauncherApp — Лёгкий Android-лаунчер

Лёгкий лаунчер для Android 5.1+ (API 21+) с:
- **Часами** — текущее время и дата на русском
- **Погодой** в 8 городах России (Open-Meteo API)
- **Радио** — 10 русских радиостанций (ExoPlayer)

## Структура проекта

```
LauncherApp/
├── app/
│   ├── build.gradle          — зависимости (ExoPlayer, Material, etc.)
│   ├── proguard-rules.pro    — правила минификации
│   └── src/main/
│       ├── AndroidManifest.xml   — манифест (HOME launcher)
│       ├── java/.../MainActivity.java — вся логика
│       └── res/
│           ├── layout/
│           │   ├── activity_main.xml   — главный экран
│           │   ├── item_weather.xml    — карточка погоды
│           │   └── item_station.xml    — элемент списка станций
│           ├── values/
│           │   ├── colors.xml
│           │   └── themes.xml
│           └── drawable/
│               └── ic_launcher.xml
├── build.gradle
├── settings.gradle
├── gradle.properties
└── gradle/wrapper/gradle-wrapper.properties
```

## Сборка

### Через Android Studio
1. Откройте `LauncherApp` как проект
2. Дождитесь синхронизации Gradle
3. Нажмите **Build → Build Bundle(s) / APK(s)**

### Через командную строку
```bash
cd LauncherApp
# Windows
gradlew.bat assembleDebug

# Linux/Mac
./gradlew assembleDebug
```

APK появится в: `app/build/outputs/apk/debug/app-debug.apk`

## Установка на устройство

```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

Для установки как лаунчер по умолчанию:
1. Откройте приложение
2. Выберите "Домой" при предложении выбора launcher
3. Нажмите "Всегда"

## Радиостанции

| # | Название | Формат |
|---|----------|--------|
| 1 | Европа Плюс | MP3 128kbps |
| 2 | Радио России | AAC |
| 3 | Наше Радио | MP3 |
| 4 | Русское Радио | AAC |
| 5 | Авторадио | MP3 128kbps |
| 6 | Вести FM | MP3 192kbps |
| 7 | Record | MP3 128kbps |
| 8 | DFM | MP3 128kbps |
| 9 | Radio Energy | AAC |
| 10 | Комсомольская правда | MP3 128kbps |

## Погода

Города: Москва, Санкт-Петербург, Новосибирск, Екатеринбург, Казань, Краснодар, Владивосток, Сочи.

API: [Open-Meteo](https://open-meteo.com/) (бесплатный, без ключа)

## Зависимости

- AndroidX Core 1.12.0
- Material Components 1.11.0
- ExoPlayer 2.19.1 (радиоплеер)
- ConstraintLayout 2.1.4
- CardView 1.0.0

## Требования

- Android 5.1+ (API 21+)
- Интернет для погоды и радио
- Минимальный SDK: 21
