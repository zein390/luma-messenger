# Soveliq · личные сообщения

[Открыть в браузере](https://luma-messenger.zeinhaunted.workers.dev/) · [Запасной адрес](https://luma-production-76bf02eb.up.railway.app/) · [Версия для iPhone](https://github.com/zein390/luma-ios)

Soveliq поддерживает личные чаты, непрочитанные сообщения и девять тем. Приложения открывают одну веб-версию через Android WebView и Microsoft WebView2. Для работы нужен интернет. Регистрация открыта.

## Скачать 1.2

| Устройство | Загрузка | Установка |
| --- | --- | --- |
| Android 8 и новее | [Soveliq-Android.apk](https://github.com/zein390/luma-messenger/raw/refs/heads/main/downloads/Soveliq-Android.apk) | Откройте подписанный APK на устройстве. Понадобится актуальный Android System WebView. |
| Windows 10/11 x64 | [Soveliq-Windows-x64.zip](https://github.com/zein390/luma-messenger/raw/refs/heads/main/downloads/Soveliq-Windows-x64.zip) | Распакуйте весь архив, откройте Soveliq.exe внутри папки Soveliq. Нужен [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/). |
| iPhone и iPad | [Установить через Safari](https://github.com/zein390/luma-ios#readme) | На странице Soveliq выберите «Поделиться» → «На экран Домой». |

[Контрольные суммы SHA-256](downloads/SHA256SUMS.txt) · [Все файлы](downloads)

У Windows-версии нет подписи издателя. На Android подпись проверена при сборке, установка на физический телефон ещё не проверена.

## Начало работы

**[Регистрация открыта](https://luma-messenger.zeinhaunted.workers.dev/#signup)**. Укажите почту, пароль от 10 символов, имя и свободный @ник. Подтвердите адрес по ссылке из письма и войдите по почте и паролю. При обычном входе письмо не требуется. Для поиска собеседника введите его точный @ник.

Если вы раньше входили по ссылке, введите прежнюю почту и нажмите «Задать или восстановить пароль». Перейдите по ссылке из письма и задайте пароль. Сохранится прежний профиль с перепиской.

### Если нет связи

Откройте [основной адрес](https://luma-messenger.zeinhaunted.workers.dev/) или [резервный адрес](https://luma-production-76bf02eb.up.railway.app/). Резервный адрес работает, пока доступен сервис Railway. Оба используют одну базу. На другом адресе потребуется повторный вход, оформление сохраняется отдельно. При недоступности WebSocket клиент может получать обновления по HTTPS с задержкой. Пока в очереди есть сообщения, оставьте окно открытым.

Soveliq хранит историю на сервере. Сквозного шифрования нет. Не публикуйте в Issues личные сообщения, одноразовые ссылки или содержимое писем.

## Сборка

Скрипты запускаются из корня проекта в PowerShell 7.4+ на Windows с установленным .NET Framework 4.8. Папку для результата создайте заранее.

- Android использует JDK 21, Android SDK Platform 36 и Build Tools 36.0.0. Выполните `./android/build.ps1 -Sdk $env:ANDROID_HOME -Jdk $env:JAVA_HOME -Out "$PWD/Soveliq.apk"`. При первом запуске создаётся собственный ключ в локальной папке LumaMessenger-Signing. Сохраните его для обновлений своей сборки.
- Windows использует [Microsoft.Web.WebView2 1.0.4402.50](https://www.nuget.org/packages/Microsoft.Web.WebView2/1.0.4402.50). Распакуйте пакет NuGet в WebViewSDK, выполните `./windows/build.ps1 -Sdk "$PWD\WebViewSDK" -Out "$PWD\Soveliq"`. В архив включайте всю папку Soveliq вместе с лицензией и уведомлениями Microsoft.

