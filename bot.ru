
import os
from telegram import Update
from telegram.ext import (
    Application,
    CommandHandler,
    ContextTypes,
)

async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "Привет! 👋\n\n"
        "Я — бот сайта «Сравнивай».\n"
        "Помогу искать и сравнивать товары.\n\n"
        "Выбери команду:\n"
        "/search — найти товар\n"
        "/compare — сравнить товары\n"
        "/favorites — избранное\n"
        "/help — помощь"
    )

async def search(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "Напиши название товара, который хочешь найти.\n"
        "Поиск по каталогу подключим следующим этапом."
    )

async def compare(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "Скоро здесь можно будет сравнивать товары!"
    )

async def favorites(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "Раздел избранного пока настраивается."
    )

async def help_command(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text(
        "Команды бота:\n"
        "/start — запуск\n"
        "/search — поиск товара\n"
        "/compare — сравнение\n"
        "/favorites — избранное"
    )

def main():
    token = os.getenv("BOT_TOKEN")

    if not token:
        raise RuntimeError("Не задан BOT_TOKEN")

    app = Application.builder().token(token).build()

    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("search", search))
    app.add_handler(CommandHandler("compare", compare))
    app.add_handler(CommandHandler("favorites", favorites))
    app.add_handler(CommandHandler("help", help_command))

    app.run_polling()

if __name__ == "__main__":
    main()
