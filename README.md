<div align="center">

# 📲 MT5 to Telegram (free EA)

**Built in public by [Quant & Candles](https://www.youtube.com/@quantandcandles)**
Trading strategies turned into running code · Forex · Gold · Crypto · Prop firms · AI

[![YouTube](https://img.shields.io/badge/YouTube-Watch-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@quantandcandles)
[![Telegram](https://img.shields.io/badge/Telegram-Free%20Bots-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/quantandcandles)
[![Instagram](https://img.shields.io/badge/Instagram-Follow-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/quantandcandles)

</div>

---

## ⚡ What it does

Sends a Telegram message every time a trade opens or closes in your MT5.

- **Open** → buy or sell, symbol, entry, stop loss, take profit
- **Close** → symbol and close price (profit is optional and off by default)
- Works with trades you open by hand and trades from other EAs
- It only sends messages. It never opens, changes or closes a trade

## ⬇️ Download

Open **[QC_MT5_to_Telegram.mq5](QC_MT5_to_Telegram.mq5)** and click the download button at the top right of the file.

## 🚀 Setup

**1. Make your Telegram bot**

1. In Telegram, open **@BotFather** and send `/newbot`
2. Give it a name and copy the **token**. Never share it: anyone who has it can control your bot
3. Make a **public channel** and add your bot as an **admin** that can post messages

**2. Let MT5 talk to Telegram** (most people miss this)

1. In MT5: **Tools → Options → Expert Advisors**
2. Tick **Allow WebRequest for listed URL**
3. Add `https://api.telegram.org`

**3. Start the EA**

1. In MT5: **File → Open Data Folder**, then `MQL5` → `Experts`. Copy the file there
2. Double-click the file to open MetaEditor and press **F7**
3. Back in MT5, drag the EA onto **one** chart
4. Paste your bot token and your channel name, like `@yourchannel`
5. Switch on **Algo Trading**

You should see "MT5 is connected" in your channel. Try it on a demo account first.

## ⚙️ Settings

| Setting | What it does |
|---------|--------------|
| Bot token | from BotFather, keep it secret |
| Channel | `@name`, or the `-100...` id for a private channel |
| Send when a trade opens / closes | turn each one on or off |
| Show lot size / Show profit | off by default |
| Only this magic number | `0` sends all trades |
| Test message at start | sends one message when the EA starts |

## ❓ Nothing arrives?

- Is `https://api.telegram.org` in the list, and the box ticked?
- Is **Algo Trading** on?
- Is your bot an **admin** of the channel?
- Look at the **Experts** tab at the bottom of MT5. The reason is printed there
- MT5 must stay open. If it is closed, no messages are sent
- Use the EA on one chart only, or you get every message twice

## 🛠️ Want this built for your own strategy?

Send me your rules, your market and your platform, and I turn it into a bot that runs on your account. MT5 EAs, Telegram signal copiers, prop firm safe bots, crypto bots.

**DM [@fxwithalex](https://t.me/fxwithalex) on Telegram**

---

<div align="center">

Trading is risky. This is a tool, not financial advice. Test on a demo account first.

</div>
