import logging
from telegram import Update
from telegram.ext import ApplicationBuilder, CommandHandler, ContextTypes

# Token kamu sudah saya masukkan di sini
TOKEN = '8721767067:AAFBdWaR1fUFMrENDAuD5wqbOW1Sf0hvtGw'

async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text("Halo! Sistem IoT kamu sudah aktif.")

async def cek(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text("Data Sensor: 27.5°C (Simulasi)")

if __name__ == '__main__':
    app = ApplicationBuilder().token(TOKEN).build()
    
    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("cek", cek))
    
    print("Bot AKTIF. Silakan klik START di Telegram.")
    app.run_polling()
