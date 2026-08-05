-- Register the plugin module into the AdiBags framework
local addon = LibStub("AceAddon-3.0"):GetAddon("AdiBags", true)
if not addon then return end

local mod = addon:NewModule("VendorCurrencies", "AceEvent-3.0")

-- Setup basic layout frame container
function mod:OnInitialize()
    self.widget = CreateFrame("Frame", nil, UIParent)
    self.text = self.widget:CreateFontString(nil, "BACKGROUND", "GameFontHighlightSmall")
    self.text:SetPoint("BOTTOMLEFT", 10, 5)
    self.text:SetJustifyH("LEFT")
end

-- Hook into AdiBags opening to start refreshing text
function mod:OnEnable()
    self:RegisterMessage("AdiBags_PreAnchorWidgets", "UpdateWidgetText")
    self:RegisterEvent("BAG_UPDATE", "UpdateWidgetText")
end

-- Custom Function to scan your items and update the string format
function mod:UpdateWidgetText()
    -- PvE Badge/Emblem Item IDs
    local justice = GetItemCount(29434) or 0
    local heroism = GetItemCount(40752) or 0
    local valor = GetItemCount(40753) or 0
    local conquest = GetItemCount(45615) or 0
    local triumph = GetItemCount(47241) or 0
    local frost = GetItemCount(49426) or 0

    -- PvP Token Item IDs
    local wgMark = GetItemCount(43589) or 0
    local skShard = GetItemCount(43228) or 0

    -- Profession & World Event Item IDs
    local cooking = GetItemCount(43016) or 0
    local jcToken = GetItemCount(41596) or 0
    local seal = GetItemCount(44990) or 0
    
    -- Hidden API Currencies (Honor & Arena)
    local honor = GetHonorCurrency() or 0
    local arena = GetArenaCurrency() or 0

    -- Create a compact, color-coded text layout spanning three main brackets
    local output = string.format(
        "|cffffd100Badges:|r BoJ:%d H:%d V:%d C:%d T:%d F:%d  |  |cff00ff00PvP:|r Hon:%d Ap:%d WG:%d Shd:%d  |  |cff00ffffMisc:|r Cook:%d JC:%d Seal:%d",
        justice, heroism, valor, conquest, triumph, frost, honor, arena, wgMark, skShard, cooking, jcToken, seal
    )
    
    self.text:SetText(output)
end

-- Inject our custom text box straight into the default AdiBags anchor system
function mod:GetWidget(container)
    self.widget:SetParent(container)
    -- Expanded width to 750 to fit the new text tracking additions seamlessly
    self.widget:SetWidth(750)
    self.widget:SetHeight(20)
    return self.widget
end

-- Register this whole file as a valid bottom-row component
addon:RegisterWidget("VendorCurrencies", 20, mod.GetWidget, mod)
