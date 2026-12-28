<div align="center">

<img src="assets/banner.gif" alt="MT5 to Telegram: every trade, straight to your phone" width="100%">

<br><br>

<a href="https://github.com/quantandcandles/mt5-to-telegram/raw/main/QC_MT5_to_Telegram.zip"><img src="https://img.shields.io/badge/⬇_DOWNLOAD_THE_FREE_EA-FFB31F?style=for-the-badge&labelColor=FFB31F" alt="Download the free EA" height="46"></a>

<sub>Want to read the code first? <a href="QC_MT5_to_Telegram.mq5">Open it here</a></sub>

<br>

![Price](https://img.shields.io/badge/price-free-17B567?style=flat-square)
![Platform](https://img.shields.io/badge/platform-MetaTrader_5-0A5FA8?style=flat-square)
![Language](https://img.shields.io/badge/language-MQL5-111827?style=flat-square)
![Setup](https://img.shields.io/badge/setup-about_5_minutes-FFB31F?style=flat-square)
![Trades](https://img.shields.io/badge/places_trades-never-F2463B?style=flat-square)

[![YouTube](https://img.shields.io/badge/YouTube-Watch-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@quantandcandles)
[![Telegram](https://img.shields.io/badge/Telegram-Free%20Bots-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/quantandcandles)
[![Instagram](https://img.shields.io/badge/Instagram-Follow-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/quantandcandles)

**[What you get](#-what-you-get)** · **[Setup](#-setup-in-4-steps)** · **[Settings](#%EF%B8%8F-settings)** · **[Nothing arrives?](#-nothing-arrives)** · **[Custom bots](#%EF%B8%8F-want-a-bot-for-your-own-strategy)**

</div>

---

## 📲 What you get

A trade opens or closes in your MT5, and your phone buzzes. This is how the messages look:

<img src="assets/messages.png" alt="Example messages: one when a trade opens, one when it closes" width="100%">

| | |
|---|---|
| 🟢 **Trade opens** | buy or sell, symbol, entry, stop loss, take profit |
| 🔴 **Trade closes** | symbol and close price, profit only if you switch it on |
| 🤝 **Works with everything** | trades you open by hand and trades from your other EAs |
| 🔒 **Private by default** | lot size and profit stay hidden unless you turn them on |
| 🛡️ **Only sends messages** | it never opens, changes or closes a trade |

---

## 🚀 Setup in 4 steps

<table>
<tr>
<td width="50%" align="center"><h3>1 · Make your bot</h3><img src="assets/step1.gif" alt="Open BotFather, send /newbot and copy the token" width="100%"></td>
<td width="50%" align="center"><h3>2 · Make your channel</h3><img src="assets/step2.gif" alt="Make a channel and add your bot as an admin" width="100%"></td>
</tr>
<tr>
<td valign="top">In Telegram, open <b>@BotFather</b> and send <code>/newbot</code>. Give it a name and copy the <b>token</b>.</td>
<td valign="top">Make a <b>public channel</b> and add your bot as an <b>admin</b> that can post messages.</td>
</tr>
<tr>
<td width="50%" align="center"><h3>3 · Open the door in MT5</h3><img src="assets/step3.gif" alt="Tools, Options, Expert Advisors, Allow WebRequest" width="100%"></td>
<td width="50%" align="center"><h3>4 · Start the EA</h3><img src="assets/step4.gif" alt="Drop the EA on a chart, paste token and channel, switch on Algo Trading" width="100%"></td>
</tr>
<tr>
<td valign="top"><b>Tools → Options → Expert Advisors</b>. Tick <b>Allow WebRequest for listed URL</b> and add <code>https://api.telegram.org</code></td>
<td valign="top">Drop the EA on <b>one</b> chart, paste your token and <code>@yourchannel</code>, then switch on <b>Algo Trading</b>.</td>
</tr>
</table>

You should see **"MT5 is connected"** in your channel. That's it, you're done. ✅

> [!WARNING]
> Never share your bot token. Anyone who has it can control your bot.

> [!IMPORTANT]
> Step 3 is the one most people miss. Without it, no message will arrive.

<details>
<summary><b>📂 First time adding an EA to MT5? Open this</b></summary>

<br>

1. Download the zip with the yellow button at the top and unzip it
2. In MT5, open **File → Open Data Folder**, then `MQL5` → `Experts`
3. Copy `QC_MT5_to_Telegram.mq5` there
4. Double-click it. MetaEditor opens. Press **F7**
5. Back in MT5, right-click **Expert Advisors** in the Navigator and press **Refresh**
6. Drag **QC_MT5_to_Telegram** onto a chart

Try it on a demo account first.

</details>

---

## ⚙️ Settings

| Setting | Default | What it does |
|---------|:-------:|--------------|
| **Bot token** | empty | the token from BotFather |
| **Channel** | `@yourchannel` | your channel name, or the `-100...` id if it is private |
| **Send when a trade opens** | ✅ on | message for every new trade |
| **Send when a trade closes** | ✅ on | message for every closed trade |
| **Show lot size** | ❌ off | adds your lot size |
| **Show profit** | ❌ off | adds the result when a trade closes |
| **Only this magic number** | `0` | `0` sends all trades, any other number sends only that EA's trades |
| **Test message at start** | ✅ on | sends one message when the EA starts |

---

## ❓ Nothing arrives?

<details>
<summary><b>Go through this list</b></summary>

<br>

- [ ] `https://api.telegram.org` is in the list and the box is ticked
- [ ] **Algo Trading** is on
- [ ] Your bot is an **admin** of the channel
- [ ] The channel name starts with `@`
- [ ] MT5 is open. If it is closed, no messages are sent
- [ ] Look at the **Experts** tab at the bottom of MT5. The reason is printed there

**You get every message twice?** The EA is on two charts. Keep it on one.

</details>

---

## 🛠️ Want a bot for your own strategy?

Send me your rules, your market and your platform, and I turn it into a bot that runs on your account.

✅ MT5 EAs  ✅ Telegram signal copiers  ✅ Prop firm safe bots  ✅ Crypto bots

[![DM on Telegram](https://img.shields.io/badge/DM_%40fxwithalex-Tell_me_your_strategy-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/fxwithalex)

---

<div align="center">

### Did it help you? Give it a ⭐

**More free bots:** [NFP Gold News Bot](https://github.com/quantandcandles/nfp-gold-news-bot) · [Prop Firm Guard](https://github.com/quantandcandles/prop-firm-guard) · [Gold Scalping Bot](https://github.com/quantandcandles/gold-scalping-bot) · [TradingView to MT5](https://github.com/quantandcandles/tradingview-to-mt5-ai-template)

Trading is risky. This is a tool, not financial advice. Test on a demo account first.

**Built by [Quant & Candles](https://www.youtube.com/@quantandcandles)**

</div>
