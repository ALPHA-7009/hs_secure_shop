local isNearShop = false

-- حلقة ذكية تضبط وقت الانتظار (Sleep) ديناميكياً للحفاظ على resmon 0.00ms
CreateThread(function()
    while true do
        local sleep = 1000
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        isNearShop = false

        for i = 1, #Config.Shops do
            local shop = Config.Shops[i]
            local dist = #(playerCoords - shop.coords)

            if dist < 10.0 then
                sleep = 0 -- ننشط الرسم فقط عند الاقتراب
                DrawMarker(2, shop.coords.x, shop.coords.y, shop.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.3, 0, 200, 100, 150, false, true, 2, false, nil, nil, false)

                if dist < 2.0 then
                    isNearShop = true
                    -- يمكن ربطه لاحقاً مع ox_lib TextUI أو DrawText3D
                    if IsControlJustReleased(0, 38) then -- زر E
                        -- مثال تجريبي لشراء حبتين ماء من المتجر رقم i
                        TriggerServerEvent('hs_secure_shop:server:buyItem', i, 'water', 2)
                    end
                end
            end
        end

        Wait(sleep)
    end
end)

-- استقبال نتيجة العملية من السيرفر وعرض إشعار
RegisterNetEvent('hs_secure_shop:client:notify', function(msg)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandThefeedPostTicker(false, true)
end)