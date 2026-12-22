# మాంధాత Agro — Android మొబైల్ సెటప్ గైడ్

## ముందుగా తెలుసుకోవాల్సింది
ఇది UI + backend integration starter. `config.js`లో మీ Supabase వివరాలు పెట్టి, Supabase SQL మరియు Edge Functions deploy చేసిన తర్వాతే live data/payment పనిచేస్తాయి. WhatsApp, OTP providersకు వారి approval/credentials అవసరం. ఈ ప్యాకేజీని ఇప్పుడే public customersకు launch చేయవద్దు; Test modeలో పరీక్షించండి.

## Androidలో ఫైళ్లు ఎలా వాడాలి
1. ZIPను Androidలో Files app ద్వారా Extract చేయండి.
2. GitHub accountలో కొత్త repository సృష్టించండి.
3. GitHub mobile websiteలో Add file → Upload files ద్వారా ZIP extract చేసిన ఫైళ్లను upload చేయండి. (ఫైళ్లు upload చేయడం కష్టమైతే GitHub app లేదా browser Desktop site ఉపయోగించండి.)
4. Supabase project సృష్టించి SQL Editorలో `supabase/schema.sql` run చేయండి.
5. Supabase Authenticationలో owner email/password account సృష్టించండి. ఆ user UIDను SQL Editorలో `admin_users` tableలో insert చేయండి.
6. Project Settings → API నుంచి Project URL, publishable/anon key తీసుకుని `config.js`లో పెట్టండి. Service role key ఎప్పుడూ `config.js`లో పెట్టకండి.
7. Supabase Edge Functionsలో `create-payment-order`, `verify-payment`, `send-whatsapp` deploy చేయండి. Function secrets:
   - `RAZORPAY_KEY_ID`
   - `RAZORPAY_KEY_SECRET`
   - `WHATSAPP_ACCESS_TOKEN`
   - `WHATSAPP_PHONE_NUMBER_ID`
   - Supabase CLI/deploymentలో service role key platform-managed environment variableగా ఉండాలి.
8. Razorpay account KYC పూర్తి చేసి Test keysతో పరీక్షించండి. `config.js`లో Key ID మాత్రమే పెట్టండి. Secret keyను function secretగా మాత్రమే ఉంచండి.
9. Vercelలో GitHub repository import చేసి Deploy చేయండి. `https://...vercel.app` URL తెరిచి పరీక్షించండి.

## తప్పనిసరిగా పూర్తి చేయాల్సిన production పనులు
- OTP: Supabase Phone Auth provider / compliant India SMS provider configure చేసి OTP flowని UIలో integrate చేయాలి. Current starter booking form phone field-ஐ collect செய்கிறது; OTP verification flow ఇంకా wired కాదు.
- WhatsApp: Approved template names, language codes, consent capture, webhook delivery tracking configure చేయాలి. Current function is a basic template sender, booking events automatic trigger/webhook workflow ఇంకా wire చేయాలి.
- Refunds: Admin-controlled refund flow and Razorpay refund API integration ఇంకా implement చేయాలి.
- PDF: Current client-side PDF is a basic receipt. Tax invoice/numbering, actual captured payment status, Telugu font embedding, server-generated secure invoice ఇంకా production hardening అవసరం.
- Availability: Double-booking prevention కోసం machine/time slot inventory table and atomic reservation function జోడించాలి.
- Pricing: sample rates are placeholders. Owner must verify and update before launch.
- Legal: cancellation/refund, privacy, terms, GST details professional review చేయించాలి.

## Security
Never share OTP, UPI PIN, bank password, Razorpay secret, Supabase service-role key, or WhatsApp token. Do not put secrets in frontend files. Do not accept payment screenshot as proof; verify gateway payment server-side.
