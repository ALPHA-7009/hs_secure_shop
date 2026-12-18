Config = {}

-- أقصى مسافة مسموح بها للشراء (تُستخدم للتحقق في السيرفر لمنع الـ Exploits)
Config.MaxDistance = 5.0

-- مواقع المتاجر
Config.Shops = {
    {
        name = 'Central Market',
        coords = vector3(25.7, -1347.3, 29.49)
    },
    {
        name = 'Sandy Market',
        coords = vector3(1961.14, 3740.67, 32.34)
    }
}

-- قائمة الأغراض (الأسعار تُقرأ في السيرفر فقط ولا تُقبل من العميل أبداً)
Config.Items = {
    water = { label = 'Water Bottle', price = 5, maxPerPurchase = 20 },
    bread = { label = 'Bread', price = 8, maxPerPurchase = 20 },
    bandage = { label = 'Bandage', price = 50, maxPerPurchase = 5 }
}