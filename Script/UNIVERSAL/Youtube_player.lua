local LocalizationService = game:GetService("LocalizationService")
local StarterGui = game:GetService("StarterGui")

local function getLocale()
    local ok, locale = pcall(function()
        return LocalizationService.RobloxLocaleId
    end)
    if ok and type(locale) == "string" and locale ~= "" then
        return locale:lower()
    end
    local ok2, locale2 = pcall(function()
        return LocalizationService.SystemLocaleId
    end)
    if ok2 and type(locale2) == "string" and locale2 ~= "" then
        return locale2:lower()
    end
    return "en-us"
end

local function sendNotification(title, text, duration)
    for _ = 1, 10 do
        local ok = pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = title,
                Text = text,
                Duration = duration or 10
            })
        end)
        if ok then
            break
        end
        task.wait(0.25)
    end
end

local isVietnamese = getLocale():sub(1, 2) == "vi"

local title = "[MAMBO PROJECT]"
local message = isVietnamese
    and "Script được tạm thời đóng để fix bug (cảm ơn vì đã sử dụng script này trong suốt thời gian qua)"
    or "Script is temporarily closed for bug fixes (thank you for using this script over time)"

sendNotification(title, message, 10)
