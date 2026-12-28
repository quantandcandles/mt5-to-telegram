//+------------------------------------------------------------------+
//|                                        QC_MT5_to_Telegram.mq5     |
//|              Quant & Candles  |  t.me/quantandcandles             |
//|  Sends a Telegram message when a trade opens or closes in MT5.    |
//|  It never opens, changes or closes a trade.                       |
//+------------------------------------------------------------------+
#property copyright "Quant & Candles"
#property link      "https://t.me/quantandcandles"
#property version   "1.00"
#property description "Sends your MT5 trades to a Telegram channel."
#property description "First: Tools > Options > Expert Advisors > Allow WebRequest for listed URL"
#property description "and add  https://api.telegram.org"

input string InpBotToken    = "";              // Bot token from BotFather (keep it secret)
input string InpChannel     = "@yourchannel";  // Channel: @name, or -100... id if private
input bool   InpSendOpen    = true;            // Send when a trade opens
input bool   InpSendClose   = true;            // Send when a trade closes
input bool   InpShowLots    = false;           // Show lot size
input bool   InpShowProfit  = false;           // Show profit when a trade closes
input long   InpMagic       = 0;               // Only this magic number (0 = all trades)
input bool   InpTestMessage = true;            // Send a test message at start

//+------------------------------------------------------------------+
int OnInit()
  {
   if(StringLen(InpBotToken) < 20)
     {
      Alert("Paste your bot token from BotFather first.");
      return(INIT_PARAMETERS_INCORRECT);
     }
   if(StringLen(InpChannel) < 2 || InpChannel == "@yourchannel")
     {
      Alert("Write your channel name first, for example @mychannel.");
      return(INIT_PARAMETERS_INCORRECT);
     }
   if(InpTestMessage)
      SendTelegram("MT5 is connected. Trade alerts will arrive here.");
   return(INIT_SUCCEEDED);
  }

void OnTick()
  {
  }

//+------------------------------------------------------------------+
//| Every new deal passes through here                                |
//+------------------------------------------------------------------+
void OnTradeTransaction(const MqlTradeTransaction &trans,
                        const MqlTradeRequest &request,
                        const MqlTradeResult &result)
  {
   if(trans.type != TRADE_TRANSACTION_DEAL_ADD || trans.deal == 0)
      return;
   if(!HistoryDealSelect(trans.deal))
      return;

   const ENUM_DEAL_TYPE type = (ENUM_DEAL_TYPE)HistoryDealGetInteger(trans.deal, DEAL_TYPE);
   if(type != DEAL_TYPE_BUY && type != DEAL_TYPE_SELL)
      return;                                   // skip deposits, fees and so on
   // A trade closed by hand has magic 0, so check the position's own opening deal
   const long posId = HistoryDealGetInteger(trans.deal, DEAL_POSITION_ID);
   if(InpMagic != 0 && PositionMagic(trans.deal, posId) != InpMagic)
      return;

   const ENUM_DEAL_ENTRY entry = (ENUM_DEAL_ENTRY)HistoryDealGetInteger(trans.deal, DEAL_ENTRY);
   const string sym   = HistoryDealGetString(trans.deal, DEAL_SYMBOL);
   const int    dg    = (int)SymbolInfoInteger(sym, SYMBOL_DIGITS);
   const double price = HistoryDealGetDouble(trans.deal, DEAL_PRICE);
   const double lots  = HistoryDealGetDouble(trans.deal, DEAL_VOLUME);
   string text = "";

   if(entry == DEAL_ENTRY_IN)
     {
      if(!InpSendOpen)
         return;
      const double sl = HistoryDealGetDouble(trans.deal, DEAL_SL);
      const double tp = HistoryDealGetDouble(trans.deal, DEAL_TP);
      text = (type == DEAL_TYPE_BUY ? "BUY " : "SELL ") + sym + "\n\n";
      text += "Entry: " + DoubleToString(price, dg) + "\n";
      text += "SL: " + (sl > 0.0 ? DoubleToString(sl, dg) : "not set") + "\n";
      text += "TP: " + (tp > 0.0 ? DoubleToString(tp, dg) : "not set");
     }
   else
     {
      if(!InpSendClose)
         return;
      // The closing deal goes the other way, so a SELL deal closes a BUY
      text = "CLOSED " + (type == DEAL_TYPE_SELL ? "BUY " : "SELL ") + sym + "\n\n";
      text += "Close price: " + DoubleToString(price, dg);
      if(InpShowProfit)
        {
         const double pl = HistoryDealGetDouble(trans.deal, DEAL_PROFIT)
                           + HistoryDealGetDouble(trans.deal, DEAL_SWAP)
                           + HistoryDealGetDouble(trans.deal, DEAL_COMMISSION);
         text += "\nResult: " + DoubleToString(pl, 2) + " " + AccountInfoString(ACCOUNT_CURRENCY);
        }
     }
   if(InpShowLots)
      text += "\nLots: " + DoubleToString(lots, 2);
   SendTelegram(text);
  }

//+------------------------------------------------------------------+
//| Magic number of the deal that opened this position                |
//+------------------------------------------------------------------+
long PositionMagic(const ulong deal, const long posId)
  {
   long magic = HistoryDealGetInteger(deal, DEAL_MAGIC);
   if(posId > 0 && HistorySelectByPosition(posId))
     {
      const int n = HistoryDealsTotal();
      for(int i = 0; i < n; i++)
        {
         const ulong d = HistoryDealGetTicket(i);
         if(d > 0 && HistoryDealGetInteger(d, DEAL_ENTRY) == DEAL_ENTRY_IN)
           {
            magic = HistoryDealGetInteger(d, DEAL_MAGIC);
            break;
           }
        }
     }
   HistoryDealSelect(deal);
   return(magic);
  }

//+------------------------------------------------------------------+
//| Send one message through the Telegram Bot API                     |
//+------------------------------------------------------------------+
bool SendTelegram(const string text)
  {
   if(MQLInfoInteger(MQL_TESTER))
      return(false);                            // WebRequest does not work in the tester

   const string url     = "https://api.telegram.org/bot" + InpBotToken + "/sendMessage";
   const string headers = "Content-Type: application/x-www-form-urlencoded\r\n";
   const string body    = "chat_id=" + UrlEncode(InpChannel) + "&text=" + UrlEncode(text);

   char   data[], reply[];
   string replyHeaders;
   const int copied = StringToCharArray(body, data, 0, WHOLE_ARRAY, CP_UTF8);
   if(copied > 0)
      ArrayResize(data, copied - 1);            // drop the closing zero

   ResetLastError();
   const int code = WebRequest("POST", url, headers, 5000, data, reply, replyHeaders);
   if(code == 200)
      return(true);

   if(code == -1)
     {
      const int err = GetLastError();
      if(err == 4014)
         Alert("Telegram is blocked in MT5. Tools > Options > Expert Advisors > ",
               "tick Allow WebRequest and add https://api.telegram.org");
      else
         Print("Telegram message not sent. MT5 error ", err);
     }
   else
      Print("Telegram said no (", code, "): ", CharArrayToString(reply, 0, WHOLE_ARRAY, CP_UTF8));
   return(false);
  }

//+------------------------------------------------------------------+
//| Make text safe for a web request                                  |
//+------------------------------------------------------------------+
string UrlEncode(const string s)
  {
   uchar b[];
   const int n = StringToCharArray(s, b, 0, WHOLE_ARRAY, CP_UTF8) - 1;
   string out = "";
   for(int i = 0; i < n; i++)
     {
      const uchar c = b[i];
      if((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')
         || c == '-' || c == '_' || c == '.' || c == '~')
         out += CharToString(c);
      else
         out += StringFormat("%%%02X", c);
     }
   return(out);
  }
//+------------------------------------------------------------------+
