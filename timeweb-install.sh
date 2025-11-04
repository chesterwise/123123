#!/bin/bash
set -e

echo "🚀 Установка Finance Bot на Timeweb..."

if ! command -v node &> /dev/null; then
    echo "❌ Node.js не установлен. Установите Node.js 20+ и запустите скрипт снова."
    exit 1
fi

if ! command -v npm &> /dev/null; then
    echo "❌ npm не установлен. Установите npm и запустите скрипт снова."
    exit 1
fi

echo "📦 Установка зависимостей..."
npm install

if ! command -v pm2 &> /dev/null; then
    echo "📦 Установка PM2..."
    npm install -g pm2
fi

if [ ! -f ".env" ]; then
    echo "⚠️ Файл .env не найден. Создайте .env файл с необходимыми переменными:"
    echo "TELEGRAM_BOT_TOKEN=ваш_токен"
    echo "DATABASE_URL=postgresql://..."
    echo "NODE_ENV=production"
    exit 1
fi

mkdir -p logs

echo "🔧 Остановка старых процессов (если есть)..."
pm2 delete finance-bot 2>/dev/null || true
pm2 delete inngest-server 2>/dev/null || true

echo "🚀 Запуск Inngest сервера..."
pm2 start ./scripts/inngest.sh --name "inngest-server" --max-memory-restart 300M

sleep 3

echo "🚀 Запуск Finance Bot..."
pm2 start npm --name "finance-bot" -- run dev --max-memory-restart 500M

echo "💾 Сохранение конфигурации PM2..."
pm2 save

echo "🔧 Настройка автозапуска..."
pm2 startup

echo "✅ Установка завершена!"
echo ""
echo "📋 Полезные команды:"
echo "  pm2 list              - список процессов"
echo "  pm2 logs finance-bot  - логи бота"
echo "  pm2 restart finance-bot - перезапуск бота"
echo "  pm2 stop finance-bot  - остановка бота"
echo ""
echo "🌐 Настройте webhook командой:"
echo "  npm run setup:webhook"
