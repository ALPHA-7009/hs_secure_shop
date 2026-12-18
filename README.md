# hs_secure_shop

نظام متجر محمي لسيرفرات **FiveM (Lua 5.4)** مبني بنظام **Standalone** مع تركيز كامل على الأمان والأداء.

## أبرز المميزات
- **Server-side Validation:** حساب الأسعار من `config.lua` فقط، التحقق من المسافة، ومنع الكميات السالبة أو الكسرية.
- **Anti-Exploit & Rate Limiting:** منع الـ Spam وتنظيف بيانات اللاعبين تلقائياً عند الخروج (`playerDropped`).
- **الأداء:** استهلاك عميل `0.00ms` في وضع الخمول عبر فترات انتظار ديناميكية.

## ملفات المشروع
- `fxmanifest.lua`
- `config.lua`
- `client.lua`
- `server.lua`
