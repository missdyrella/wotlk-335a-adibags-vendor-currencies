-- Register the plugin module into the AdiBags framework
local addon = LibStub("AceAddon-3.0"):GetAddon("AdiBags", true)
if not addon then return end

local mod = addon:NewModule("VendorCurrencies", "AceEvent-3.0")
mod.defaultState = true

-- Setup basic layout frame container
function mod:OnInitialize()
    self.widget = CreateFrame("Frame", nil, UIParent)
    self.text = self.widget:CreateFontString(nil, "BACKGROUND", "GameFontHighlightSmall")
    self.text:SetPoint("BOTTOMLEFT", 10, 5)
    self.text:SetJustifyH("LEFT")

    -- Register widget when module initializes
    if addon.RegisterWidget then
        addon:RegisterWidget("VendorCurrencies", 20, function(container) return mod:GetWidget(container) end)
    elseif AdiBags and AdiBags.RegisterWidget then
        AdiBags:RegisterWidget("VendorCurrencies", 20, function(container) return mod:GetWidget(container) end)
    end
end

-- Hook into AdiBags opening & inventory/currency updates
function mod:OnEnable()
    self:RegisterMessage("AdiBags_PreAnchorWidgets", "UpdateWidgetText")
    self:RegisterEvent("BAG_UPDATE", "UpdateWidgetText")
    self:RegisterEvent("CURRENCY_DISPLAY_UPDATE", "UpdateWidgetText")
    self:RegisterEvent("HONOR_CURRENCY_UPDATE", "UpdateWidgetText")
    self:UpdateWidgetText()
end

-- Dynamically scans all entries in the Currency tab
function mod:UpdateWidgetText()
    local currencies = {}
    local totalEntries = GetCurrencyListSize()

    for i = 1, totalEntries do
        local name, isHeader, _, _, _, count = GetCurrencyListInfo(i)
        if not isHeader and name then
            local amount = count or 0
            table.insert(currencies, string.format("%s: %d", name, amount))
        end
    end

    local output = table.concat(currencies, "  |cff808080•|r  ")
    if #currencies == 0 then
        output = "|cff808080No currencies found|r"
    end

    self.text:SetText(output)
end

-- Inject custom text box into default AdiBags anchor system
function mod:GetWidget(container)
    self.widget:SetParent(container)
    self.widget:SetWidth(1200)
    self.widget:SetHeight(20)
    return self.widget
end