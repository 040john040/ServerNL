NLCore = {}
NLCore.PlayerData = {}
NLCore.PlayerLoaded = false
NLCore.ServerCallbacks = {}
NLCore.TimeoutCallbacks = {}

-- Utility functies
function NLCore.Math.Round(value, numDecimalPlaces)
    if not numDecimalPlaces then return math.floor(value + 0.5) end
    local power = 10 ^ numDecimalPlaces
    return math.floor((value * power) + 0.5) / power
end

function NLCore.Math.GroupDigits(value)
    local formatted = value
    while true do
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1.%2')
        if k == 0 then break end
    end
    return formatted
end

function NLCore.Math.Trim(value)
    if not value then return nil end
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end

-- Tabel functies
function NLCore.Table.SizeOf(t)
    local count = 0
    for _ in pairs(t) do
        count = count + 1
    end
    return count
end

function NLCore.Table.Contains(table, element)
    for _, value in pairs(table) do
        if value == element then
            return true
        end
    end
    return false
end

function NLCore.Table.Clone(t)
    if type(t) ~= 'table' then return t end
    local meta = getmetatable(t)
    local target = {}
    for k, v in pairs(t) do
        if type(v) == 'table' then
            target[k] = NLCore.Table.Clone(v)
        else
            target[k] = v
        end
    end
    setmetatable(target, meta)
    return target
end

-- Bereken belasting op inkomen
function NLCore.CalculateTax(amount)
    local tax = 0
    local remaining = amount

    for _, bracket in ipairs(Config.Economy.TaxBrackets) do
        if remaining > 0 then
            local taxableInBracket = math.min(remaining, bracket.max - bracket.min)
            tax = tax + (taxableInBracket * (bracket.rate / 100))
            remaining = remaining - taxableInBracket
        else
            break
        end
    end

    -- Sociale premies
    tax = tax + (amount * (Config.Economy.SocialTax / 100))

    return NLCore.Math.Round(tax, 2)
end

-- Bereken netto salaris
function NLCore.CalculateNetSalary(grossAmount)
    local tax = NLCore.CalculateTax(grossAmount)
    return NLCore.Math.Round(grossAmount - tax, 2)
end

-- Bereken BTW
function NLCore.CalculateVAT(amount, rate)
    local vatRate = Config.Economy.VAT[rate] or Config.Economy.VAT.high
    local vatAmount = amount * (vatRate / 100)
    return NLCore.Math.Round(vatAmount, 2)
end

-- Bereken prijs inclusief BTW
function NLCore.CalculatePriceWithVAT(amount, rate)
    local vatRate = Config.Economy.VAT[rate] or Config.Economy.VAT.high
    local totalAmount = amount * (1 + (vatRate / 100))
    return NLCore.Math.Round(totalAmount, 2)
end

-- Format geld
function NLCore.FormatMoney(amount)
    local formatted = NLCore.Math.GroupDigits(NLCore.Math.Round(amount, 2))
    return Config.Currency .. formatted
end

-- Get job loon
function NLCore.GetJobWage(jobName)
    return Config.Economy.JobWages[jobName] or Config.Economy.MinimumWage
end

-- Bereken hypotheek maandlasten
function NLCore.CalculateMortgage(amount, years)
    local monthlyRate = (Config.Economy.MortgageInterest / 100) / 12
    local numberOfPayments = years * 12
    local monthlyPayment = amount * (monthlyRate * (1 + monthlyRate)^numberOfPayments) / ((1 + monthlyRate)^numberOfPayments - 1)
    return NLCore.Math.Round(monthlyPayment, 2)
end

-- Distance berekenen
function NLCore.GetDistanceBetweenCoords(coords1, coords2)
    local x1, y1, z1 = coords1.x, coords1.y, coords1.z
    local x2, y2, z2 = coords2.x, coords2.y, coords2.z
    return math.sqrt((x2 - x1)^2 + (y2 - y1)^2 + (z2 - z1)^2)
end

-- Random string generator
function NLCore.GenerateRandomString(length)
    local charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local randomString = ""
    math.randomseed(GetGameTimer())

    for i = 1, length do
        local rand = math.random(#charset)
        randomString = randomString .. string.sub(charset, rand, rand)
    end

    return randomString
end

-- BSN Generator (voor RP, geen echte BSN)
function NLCore.GenerateBSN()
    local bsn = ""
    for i = 1, 9 do
        bsn = bsn .. tostring(math.random(0, 9))
    end
    return bsn
end

-- Kenteken Generator (Nederlandse kenteken format)
function NLCore.GeneratePlate()
    local formats = {
        "XX-XX-XX",  -- 12-AB-34
        "X-XXX-XX",  -- 1-ABC-23
        "XX-XXX-X",  -- 12-ABC-3
        "XXX-XX-X",  -- 123-AB-4
        "X-XX-XXX",  -- 1-AB-234
    }

    local format = formats[math.random(#formats)]
    local plate = ""

    for i = 1, #format do
        local char = format:sub(i, i)
        if char == "X" then
            if math.random(2) == 1 then
                -- Letter
                plate = plate .. string.char(math.random(65, 90))
            else
                -- Nummer
                plate = plate .. tostring(math.random(0, 9))
            end
        else
            plate = plate .. char
        end
    end

    return plate
end

-- Telefoonnummer generator (NL format)
function NLCore.GeneratePhone()
    local prefix = "06"
    local number = ""
    for i = 1, 8 do
        number = number .. tostring(math.random(0, 9))
    end
    return prefix .. number
end

-- IBAN Generator (NL format, voor RP)
function NLCore.GenerateIBAN()
    local iban = "NL"
    -- 2 check cijfers
    iban = iban .. string.format("%02d", math.random(10, 99))
    -- 4 letter bankcode
    for i = 1, 4 do
        iban = iban .. string.char(math.random(65, 90))
    end
    -- 10 cijfers rekeningnummer
    for i = 1, 10 do
        iban = iban .. tostring(math.random(0, 9))
    end
    return iban
end

-- Datum/Tijd formatting
function NLCore.FormatDate(timestamp)
    return os.date("%d-%m-%Y", timestamp)
end

function NLCore.FormatDateTime(timestamp)
    return os.date("%d-%m-%Y %H:%M:%S", timestamp)
end

function NLCore.FormatTime(timestamp)
    return os.date("%H:%M:%S", timestamp)
end

-- Validatie functies
function NLCore.IsValidEmail(email)
    return string.match(email, "^[%w._%%-]+@[%w._%%-]+%.%w+$") ~= nil
end

function NLCore.IsValidPhone(phone)
    return string.match(phone, "^06%d%d%d%d%d%d%d%d$") ~= nil
end

function NLCore.IsValidPostcode(postcode)
    return string.match(postcode, "^%d%d%d%d%s?[A-Z][A-Z]$") ~= nil
end

-- Logging functie
function NLCore.Log(message, type)
    local prefix = "^7[NL-CORE]^0"
    local color = "^7"

    if type == "error" then
        color = "^1"
    elseif type == "success" then
        color = "^2"
    elseif type == "warning" then
        color = "^3"
    elseif type == "info" then
        color = "^5"
    end

    print(prefix .. " " .. color .. message .. "^0")
end

-- Debug print
function NLCore.Debug(message)
    if Config.Debug then
        NLCore.Log("[DEBUG] " .. message, "info")
    end
end

-- Dump table voor debugging
function NLCore.DumpTable(t, indent)
    indent = indent or 0
    local indentStr = string.rep("  ", indent)

    if type(t) == "table" then
        print(indentStr .. "{")
        for k, v in pairs(t) do
            if type(v) == "table" then
                print(indentStr .. "  [" .. tostring(k) .. "] = ")
                NLCore.DumpTable(v, indent + 1)
            else
                print(indentStr .. "  [" .. tostring(k) .. "] = " .. tostring(v))
            end
        end
        print(indentStr .. "}")
    else
        print(indentStr .. tostring(t))
    end
end
