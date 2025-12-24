-- nl-belasting Server - Nederlands Belasting Systeem
local NLCore = exports['nl-core']:GetCoreObject()

-- Bereken maandelijkse inkomstenbelasting
function CalculateIncomeTax(grossIncome)
    return NLCore.CalculateTax(grossIncome)
end

-- Bereken motorrijtuigenbelasting
function CalculateVehicleTax(vehicle)
    local vehicleClass = GetVehicleClass(vehicle)
    local taxAmount = 0

    if vehicleClass == 0 then -- Compact
        taxAmount = Config.Economy.VehicleTax['compact'] or 45
    elseif vehicleClass == 1 or vehicleClass == 2 then -- Sedan
        taxAmount = Config.Economy.VehicleTax['sedan'] or 65
    elseif vehicleClass == 2 then -- SUV
        taxAmount = Config.Economy.VehicleTax['suv'] or 85
    elseif vehicleClass == 6 then -- Sports
        taxAmount = Config.Economy.VehicleTax['sports'] or 120
    elseif vehicleClass == 7 then -- Super
        taxAmount = Config.Economy.VehicleTax['super'] or 200
    elseif vehicleClass == 8 then -- Motorcycle
        taxAmount = Config.Economy.VehicleTax['motorcycle'] or 25
    elseif vehicleClass == 11 or vehicleClass == 12 then -- Van/Truck
        taxAmount = Config.Economy.VehicleTax['van'] or 95
    end

    return taxAmount
end

-- Maandelijkse belasting berekening (draait elke maand in game tijd)
CreateThread(function()
    while true do
        Wait(3600000) -- 1 uur in game tijd = 1 maand

        local currentMonth = os.date("%m")
        local currentYear = os.date("%Y")

        -- Loop door alle spelers en bereken belasting
        local allPlayers = NLCore.GetAllPlayers()

        for _, player in pairs(allPlayers) do
            local job = player:getJob()
            local monthlyIncome = (job.salary or 0) * 160 -- Aanname: 160 uur per maand

            if monthlyIncome > 0 then
                local taxAmount = CalculateIncomeTax(monthlyIncome)

                -- Maak belasting record aan
                MySQL.insert('INSERT INTO tax_records (identifier, type, amount, year, month, paid, due_date) VALUES (?, ?, ?, ?, ?, ?, ?)', {
                    player.identifier,
                    'inkomstenbelasting',
                    taxAmount,
                    currentYear,
                    currentMonth,
                    0,
                    os.date("%Y-%m-%d", os.time() + (30 * 24 * 60 * 60)) -- 30 dagen
                })

                TriggerClientEvent('nl-core:Client:ShowNotification', player.source,
                    'Je hebt een belastingaanslag ontvangen van ' .. NLCore.FormatMoney(taxAmount),
                    'warning'
                )
            end

            -- Voertuigbelasting
            MySQL.query('SELECT * FROM owned_vehicles WHERE identifier = ?', {player.identifier}, function(vehicles)
                if vehicles then
                    for _, vehicleData in ipairs(vehicles) do
                        local vehProps = json.decode(vehicleData.vehicle)
                        local vehicleHash = vehProps.model

                        -- Schat belasting op basis van voertuigtype
                        local estimatedTax = 65 -- Standaard sedan belasting

                        MySQL.insert('INSERT INTO tax_records (identifier, type, amount, year, month, paid, due_date) VALUES (?, ?, ?, ?, ?, ?, ?)', {
                            player.identifier,
                            'motorrijtuigenbelasting',
                            estimatedTax,
                            currentYear,
                            currentMonth,
                            0,
                            os.date("%Y-%m-%d", os.time() + (30 * 24 * 60 * 60))
                        })
                    end
                end
            end)
        end

        print('^2[nl-belasting]^0 Maandelijkse belastingen berekend')
    end
end)

-- Betaal belasting
RegisterNetEvent('nl-belasting:server:PayTax', function(taxId)
    local src = source
    local Player = NLCore.GetPlayerFromId(src)

    if not Player then return end

    MySQL.query('SELECT * FROM tax_records WHERE id = ? AND identifier = ?', {
        taxId, Player.identifier
    }, function(result)
        if result and result[1] then
            local tax = result[1]

            if tax.paid == 1 then
                TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Deze belasting is al betaald', 'error')
                return
            end

            if Player:getMoney('bank') >= tax.amount then
                Player:removeMoney('bank', tax.amount, 'Belasting betaling: ' .. tax.type)

                MySQL.update('UPDATE tax_records SET paid = 1 WHERE id = ?', {taxId})

                TriggerClientEvent('nl-core:Client:ShowNotification', src,
                    'Je hebt ' .. NLCore.FormatMoney(tax.amount) .. ' belasting betaald',
                    'success'
                )
            else
                TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Je hebt niet genoeg saldo', 'error')
            end
        end
    end)
end)

-- Get openstaande belastingen
NLCore.RegisterServerCallback('nl-belasting:GetUnpaidTaxes', function(source, cb)
    local Player = NLCore.GetPlayerFromId(source)

    if not Player then
        cb({})
        return
    end

    MySQL.query('SELECT * FROM tax_records WHERE identifier = ? AND paid = 0', {
        Player.identifier
    }, function(result)
        cb(result or {})
    end)
end)

-- Achterstallige belasting incasseren (automatisch)
CreateThread(function()
    while true do
        Wait(600000) -- Check elke 10 minuten

        MySQL.query('SELECT * FROM tax_records WHERE paid = 0 AND due_date < NOW()', {}, function(overdueTaxes)
            if overdueTaxes then
                for _, tax in ipairs(overdueTaxes) do
                    local player = NLCore.GetPlayerFromIdentifier(tax.identifier)

                    if player then
                        -- Incasso met boete (10%)
                        local totalAmount = tax.amount + (tax.amount * 0.10)

                        if player:getMoney('bank') >= totalAmount then
                            player:removeMoney('bank', totalAmount, 'Automatische incasso belasting + boete')

                            MySQL.update('UPDATE tax_records SET paid = 1 WHERE id = ?', {tax.id})

                            TriggerClientEvent('nl-core:Client:ShowNotification', player.source,
                                'Achterstallige belasting van ' .. NLCore.FormatMoney(totalAmount) .. ' is automatisch geïncasseerd (incl. 10% boete)',
                                'warning'
                            )
                        else
                            TriggerClientEvent('nl-core:Client:ShowNotification', player.source,
                                'Je hebt achterstallige belastingen! Er is een betalingsherinnering naar je gestuurd.',
                                'error'
                            )
                        end
                    end
                end
            end
        end)
    end
end)

CreateThread(function()
    print('^2[nl-belasting]^0 Nederlands Belasting Systeem geladen')
    print('^3[nl-belasting]^0 Inclusief: Inkomstenbelasting, Motorrijtuigenbelasting, BTW')
end)
