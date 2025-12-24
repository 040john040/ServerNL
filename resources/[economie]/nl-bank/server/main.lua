-- nl-bank Server - Nederlandse Bank Systeem
local NLCore = exports['nl-core']:GetCoreObject()

-- Bank rekening aanmaken
RegisterNetEvent('nl-bank:server:CreateAccount', function()
    local src = source
    local Player = NLCore.GetPlayerFromId(src)

    if not Player then return end

    local iban = NLCore.GenerateIBAN()

    MySQL.insert('INSERT INTO bank_accounts (identifier, iban, balance) VALUES (?, ?, ?)', {
        Player.identifier,
        iban,
        Player:getMoney('bank')
    }, function(insertId)
        if insertId then
            TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Bankrekening aangemaakt: ' .. iban, 'success')
        end
    end)
end)

-- Geld storten
RegisterNetEvent('nl-bank:server:Deposit', function(amount)
    local src = source
    local Player = NLCore.GetPlayerFromId(src)

    if not Player then return end

    amount = tonumber(amount)
    if not amount or amount <= 0 then
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Ongeldig bedrag', 'error')
        return
    end

    if Player:getMoney('cash') >= amount then
        Player:removeMoney('cash', amount, 'Bank storting')
        Player:addMoney('bank', amount, 'Bank storting')

        -- Log transactie
        MySQL.insert('INSERT INTO bank_transactions (identifier, type, amount, description, balance_after) VALUES (?, ?, ?, ?, ?)', {
            Player.identifier,
            'deposit',
            amount,
            'Storting bij de bank',
            Player:getMoney('bank')
        })

        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Je hebt ' .. NLCore.FormatMoney(amount) .. ' gestort', 'success')
    else
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Je hebt niet genoeg cash', 'error')
    end
end)

-- Geld opnemen
RegisterNetEvent('nl-bank:server:Withdraw', function(amount)
    local src = source
    local Player = NLCore.GetPlayerFromId(src)

    if not Player then return end

    amount = tonumber(amount)
    if not amount or amount <= 0 then
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Ongeldig bedrag', 'error')
        return
    end

    if Player:getMoney('bank') >= amount then
        Player:removeMoney('bank', amount, 'Bank opname')
        Player:addMoney('cash', amount, 'Bank opname')

        -- Log transactie
        MySQL.insert('INSERT INTO bank_transactions (identifier, type, amount, description, balance_after) VALUES (?, ?, ?, ?, ?)', {
            Player.identifier,
            'withdraw',
            amount,
            'Opname bij de bank',
            Player:getMoney('bank')
        })

        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Je hebt ' .. NLCore.FormatMoney(amount) .. ' opgenomen', 'success')
    else
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Je hebt niet genoeg saldo', 'error')
    end
end)

-- Geld overmaken
RegisterNetEvent('nl-bank:server:Transfer', function(targetId, amount, description)
    local src = source
    local Player = NLCore.GetPlayerFromId(src)
    local Target = NLCore.GetPlayerFromId(targetId)

    if not Player or not Target then
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Speler niet gevonden', 'error')
        return
    end

    amount = tonumber(amount)
    if not amount or amount <= 0 then
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Ongeldig bedrag', 'error')
        return
    end

    if Player:getMoney('bank') >= amount then
        Player:removeMoney('bank', amount, 'Overboeking naar ' .. Target.name)
        Target:addMoney('bank', amount, 'Overboeking van ' .. Player.name)

        -- Log transacties
        MySQL.insert('INSERT INTO bank_transactions (identifier, type, amount, description, balance_after) VALUES (?, ?, ?, ?, ?)', {
            Player.identifier,
            'transfer_out',
            amount,
            description or 'Overboeking naar ' .. Target.name,
            Player:getMoney('bank')
        })

        MySQL.insert('INSERT INTO bank_transactions (identifier, type, amount, description, balance_after) VALUES (?, ?, ?, ?, ?)', {
            Target.identifier,
            'transfer_in',
            amount,
            description or 'Overboeking van ' .. Player.name,
            Target:getMoney('bank')
        })

        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Overboeking van ' .. NLCore.FormatMoney(amount) .. ' voltooid', 'success')
        TriggerClientEvent('nl-core:Client:ShowNotification', targetId, 'Je hebt ' .. NLCore.FormatMoney(amount) .. ' ontvangen', 'success')
    else
        TriggerClientEvent('nl-core:Client:ShowNotification', src, 'Je hebt niet genoeg saldo', 'error')
    end
end)

-- Get transactiegeschiedenis
NLCore.RegisterServerCallback('nl-bank:GetTransactions', function(source, cb)
    local Player = NLCore.GetPlayerFromId(source)

    if not Player then
        cb({})
        return
    end

    MySQL.query('SELECT * FROM bank_transactions WHERE identifier = ? ORDER BY timestamp DESC LIMIT 50', {
        Player.identifier
    }, function(result)
        cb(result or {})
    end)
end)

CreateThread(function()
    print('^2[nl-bank]^0 Nederlandse Bank Systeem geladen')
end)
