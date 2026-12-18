-- حماية بسيطة ضد الـ Spam (Rate Limiting)
local lastPurchase = {}

-- دالة وهمية لتمثيل الربط مع إطار العمل (QBCore / ESX / Ox)
-- في المقابلة وضح أنك تستبدلها بدوال الفريمورك الخاص بالسيرفر
local function getPlayerMoney(src)
    return 500 -- مثال
end

local function removePlayerMoney(src, amount)
    -- هنا يتم استدعاء xPlayer.removeMoney(amount) أو Player.Functions.RemoveMoney
    return true
end

local function addPlayerItem(src, itemName, count)
    -- هنا يتم استدعاء xPlayer.addInventoryItem أو ox_inventory:AddItem
    return true
end

RegisterNetEvent('hs_secure_shop:server:buyItem', function(shopIndex, itemName, quantity)
    local src = source

    -- 1. التحقق من التكرار السريع (Rate Limit - ثانية واحدة بين كل عملية)
    local now = GetGameTimer()
    if lastPurchase[src] and (now - lastPurchase[src]) < 1000 then
        return
    end
    lastPurchase[src] = now

    -- 2. التحقق من صحة المدخلات (Type & Existence Validation)
    if type(shopIndex) ~= 'number' or type(itemName) ~= 'string' or type(quantity) ~= 'number' then
        print(('[SECURITY] Invalid payload from ID %s'):format(src))
        return
    end

    local shop = Config.Shops[shopIndex]
    local item = Config.Items[itemName]
    if not shop or not item then
        print(('[SECURITY] Invalid shop/item from ID %s'):format(src))
        return
    end

    -- 3. منع الكميات السالبة أو الكسرية أو المبالغ فيها
    quantity = math.floor(quantity)
    if quantity <= 0 or quantity > item.maxPerPurchase then
        TriggerClientEvent('hs_secure_shop:client:notify', src, '~r~Invalid quantity.')
        return
    end

    -- 4. التحقق من المسافة الحقيقية من السيرفر (Distance Check)
    local playerPed = GetPlayerPed(src)
    if not playerPed or playerPed == 0 then return end
    local playerCoords = GetEntityCoords(playerPed)
    if #(playerCoords - shop.coords) > Config.MaxDistance then
        print(('[SECURITY] Distance exploit attempt from ID %s'):format(src))
        return
    end

    -- 5. حساب السعر في السيرفر فقط (عدم الوثوق بالعميل أبداً)
    local totalPrice = item.price * quantity
    if getPlayerMoney(src) < totalPrice then
        TriggerClientEvent('hs_secure_shop:client:notify', src, '~r~Not enough money.')
        return
    end

    -- 6. تنفيذ العملية
    if removePlayerMoney(src, totalPrice) then
        addPlayerItem(src, itemName, quantity)
        TriggerClientEvent('hs_secure_shop:client:notify', src, ('~g~Bought %dx %s for $%d'):format(quantity, item.label, totalPrice))
    end
end)

AddEventHandler('playerDropped', function()
    lastPurchase[source] = nil
end)