# Luma · личные сообщения

[Открыть в браузере](https://luma-messenger.zeinhaunted.workers.dev/) · [Запасной адрес](https://luma-production-76bf02eb.up.railway.app/) · [Версия для iPhone](https://github.com/zein390/luma-ios)

Luma поддерживает личные чаты, непрочитанные сообщения и девять тем. Приложения открывают одну веб-версию через Android WebView и Microsoft WebView2. Для работы нужен интернет. Регистрация открыта.

## Скачать 1.1

| Устройство | Загрузка | Установка |
| --- | --- | --- |
| Android 8 и новее | [Luma-Android.apk](https://github.com/zein390/luma-messenger/raw/refs/heads/main/downloads/Luma-Android.apk) | Откройте подписанный APK на устройстве. Понадобится актуальный Android System WebView. |
| Windows 10/11 x64 | [Luma-Windows-x64.zip](https://github.com/zein390/luma-messenger/raw/refs/heads/main/downloads/Luma-Windows-x64.zip) | Распакуйте весь архив, откройте Luma.exe внутри папки Luma. Нужен [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/). |
| iPhone и iPad | [Установить через Safari](https://github.com/zein390/luma-ios#readme) | На странице Luma выберите «Поделиться» → «На экран Домой». |

[Контрольные суммы SHA-256](downloads/SHA256SUMS.txt) · [Все файлы](downloads)

У Windows-версии нет подписи издателя. На Android подпись проверена при сборке, установка на физический телефон ещё не проверена.

## Начало работы

**Регистрация открыта.** Нажмите «Создать аккаунт», укажите почту, имя и свободный @ник. Скопируйте одноразовую ссылку из письма и вставьте её в Luma в течение 15 минут. Не отправляйте ссылку для входа другим людям. После входа найдите собеседника по точному @нику. Для отправки друзьям используйте [общую ссылку на регистрацию](https://luma-messenger.zeinhaunted.workers.dev/#signup).

### Если нет связи

Откройте [основной адрес](https://luma-messenger.zeinhaunted.workers.dev/) или [резервный адрес](https://luma-production-76bf02eb.up.railway.app/). Резервный адрес работает, пока доступен сервис Railway. Оба используют одну базу. На другом адресе потребуется повторный вход, оформление сохраняется отдельно. При недоступности WebSocket клиент может получать обновления по HTTPS с задержкой. Пока в очереди есть сообщения, оставьте окно открытым.

Luma хранит историю на сервере. Сквозного шифрования нет. Не публикуйте в Issues личные сообщения, одноразовые ссылки или содержимое писем.

## Сборка

Скрипты запускаются из корня проекта в PowerShell 7.4+ на Windows с установленным .NET Framework 4.8. Папку для результата создайте заранее.

- Android использует JDK 21, Android SDK Platform 36 и Build Tools 36.0.0. Выполните `./android/build.ps1 -Sdk $env:ANDROID_HOME -Jdk $env:JAVA_HOME -Out "$PWD/Luma.apk"`. При первом запуске создаётся собственный ключ в локальной папке LumaMessenger-Signing. Сохраните его для обновлений своей сборки.
- Windows использует [Microsoft.Web.WebView2 1.0.4402.50](https://www.nuget.org/packages/Microsoft.Web.WebView2/1.0.4402.50). Распакуйте пакет NuGet в WebViewSDK, выполните `./windows/build.ps1 -Sdk "$PWD\WebViewSDK" -Out "$PWD\Luma"`. В архив включайте всю папку Luma вместе с лицензией и уведомлениями Microsoft.
