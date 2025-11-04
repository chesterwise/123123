# 🪟 Запуск бота на Windows - Краткая инструкция

## Что вам понадобится:

1. ✅ **Node.js 20** или новее
2. ✅ **Токен от @BotFather** в Telegram
3. ✅ **Проект** (скачанный из Replit)
4. ✅ **ngrok** (для доступа из интернета)

---

## 📋 Шаги установки

### 1. Установите Node.js

- Скачайте с https://nodejs.org (версия 20 LTS)
- Установите (нажимайте "Next")
- Перезапустите CMD/PowerShell

**Проверьте:**
```cmd
node -v
```
Должно показать версию (например `v20.11.0`)

---

### 2. Распакуйте проект

Скачайте проект из Replit (Download as zip) и распакуйте в любую папку, например:
```
C:\Projects\telegram-bot
```

---

### 3. Создайте файл .env

В папке проекта:
1. Скопируйте `.env.example` → переименуйте в `.env`
2. Откройте `.env` в блокноте
3. Вставьте ваш токен:

```env
TELEGRAM_BOT_TOKEN=123456789:ABCdefGHIjklMNOpqrsTUVwxyz
NODE_ENV=development
PORT=5000
```

Сохраните файл.

---

### 4. Установите зависимости

Откройте **CMD** или **PowerShell** в папке проекта:

```cmd
cd C:\Projects\telegram-bot
npm install
```

Подождите 1-2 минуты.

---

### 5. Запустите бота

```cmd
npm run dev
```

Вы увидите:
```
✅ Server running on port 5000
```

**НЕ закрывайте это окно!** Бот работает, пока окно открыто.

---

### 6. Настройте доступ из интернета (ngrok)

Telegram не может достучаться до вашего ПК напрямую. Нужен ngrok.

#### Установка ngrok:

1. Зайдите на https://ngrok.com
2. Зарегистрируйтесь (бесплатно)
3. Скачайте ngrok для Windows
4. Распакуйте в любую папку (например `C:\ngrok`)

#### Запуск ngrok:

Откройте **НОВОЕ** окно CMD и выполните:

```cmd
cd C:\ngrok
ngrok http 5000
```

Вы увидите:
```
Forwarding    https://abc123.ngrok.io -> http://localhost:5000
```

**Скопируйте этот URL** (например `https://abc123.ngrok.io`)

---

### 7. Настройте webhook

Откройте **ЕЩЁ ОДНО** окно CMD и выполните:

```cmd
curl -X POST "https://api.telegram.org/botВАШ_ТОКЕН/setWebhook" -d "url=https://abc123.ngrok.io/webhooks/telegram/action"
```

Замените:
- `ВАШ_ТОКЕН` - на ваш токен от BotFather
- `abc123.ngrok.io` - на URL из ngrok

**Пример:**
```cmd
curl -X POST "https://api.telegram.org/bot123456789:ABCdefGHI/setWebhook" -d "url=https://abc123.ngrok.io/webhooks/telegram/action"
```

Должны увидеть:
```json
{"ok":true,"result":true}
```

---

### 8. Проверьте работу

1. Откройте Telegram
2. Найдите вашего бота
3. Отправьте `/start`
4. Попробуйте `/bank 100000`
5. Попробуйте `+5000 тест`

**Бот должен отвечать!** 🎉

---

## ⚠️ Важно помнить:

У вас должны быть открыты **3 окна**:

1. **CMD #1** - бот (`npm run dev`)
2. **CMD #2** - ngrok (`ngrok http 5000`)
3. **CMD #3** - для команд (можно закрыть после настройки webhook)

**Закроете окна = бот остановится!**

---

## 🔧 Частые проблемы

### "node не является командой"
- Node.js не установлен или не в PATH
- Переустановите Node.js, перезапустите CMD

### Бот не отвечает
```cmd
# Проверьте статус webhook:
curl "https://api.telegram.org/botВАШ_ТОКЕН/getWebhookInfo"
```

Должно быть:
```json
"url": "https://abc123.ngrok.io/webhooks/telegram/action"
```

### ngrok URL изменился
- При перезапуске ngrok URL меняется
- Нужно заново настроить webhook (шаг 7)

---

## 💡 Для удобства

### Если хотите, чтобы бот работал в фоне:

```cmd
npm install -g pm2
pm2 start ecosystem.config.js
pm2 list
```

Теперь можно закрыть CMD, бот работает в фоне!

Управление:
```cmd
pm2 list      # статус
pm2 logs      # логи
pm2 restart all   # перезапуск
pm2 stop all      # остановка
```

---

## ✅ Готово!

Бот работает на вашем ПК!

**Для 24/7 работы используйте VPS** (см. `QUICK_START_TIMEWEB.md`)

---

## 📞 Нужна помощь?

Полная инструкция с решением всех проблем: **`WINDOWS_SETUP.md`**
