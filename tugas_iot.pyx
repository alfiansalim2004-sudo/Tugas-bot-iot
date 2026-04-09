
from telegram import Update
from telegram.ext import ApplicationBuilder, CommandHandler, ContextTypes

# Ganti 'TOKEN_KAMU' dengan token dari BotFather
TOKEN = '8721767067:AAFBdWaR1fUFMrENDAuD5wqbOW1Sf0hvtGwo
'

async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    await update.message.reply_text("Halo! Sistem IoT kamu sudah aktif.")

async def cek_sensor(update: Update, context: ContextTypes.DEFAULT_TYPE):
    # Simulasi pembacaan data IoT
    suhu = 27.5 
    await update.message.reply_text(f"Data Sensor Saat Ini: {suhu}°C")

if __name__ == '__main__':
    app = ApplicationBuilder().token(TOKEN).build()
    
    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("cek", cek_sensor))
    
    print("Bot sedang berjalan... Tekan Ctrl+C untuk berhenti")
    app.run_polling()

