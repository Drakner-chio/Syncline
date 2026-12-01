-- Syncline: tells you, loudly, when someone in the group has a newer
-- Syncline. Everyone sends their version with their status (field 9 of S);
-- a newer protocol counts as newer too. The newest version seen is kept
-- across sessions, so the reminder goes on until you have updated:
--   * a raid-warning style text in the middle of the screen, with a sound
--   * a red line in the chat
--   * a window with the download link to copy
-- again every 15 minutes, after every login and when you join a group; in
-- combat it waits until combat is over. The group window and the strip at
-- the RestedXP window show a red note as long as it lasts.

local ADDON, ns = ...
local L = ns.L
local U = {}
ns.Update = U

U.URL = "https://www.curseforge.com/wow/addons/syncline"
local AGAIN = 15 * 60
local lastNag, pendingCombat = nil, false

local function Parts(v)
    local t = {}
    for n in tostring(v or ""):gmatch("%d+") do t[#t + 1] = tonumber(n) end
    return t
end

-- is version a newer than version b? ("0.18.0" > "0.17.3"; "dev" never)
function U.Newer(a, b)
    if not a or not b or a == "dev" or b == "dev" then return false end
    local x, y = Parts(a), Parts(b)
    if #x == 0 or #y == 0 then return false end
    for i = 1, math.max(#x, #y) do
        local p, q = x[i] or 0, y[i] or 0
        if p ~= q then return p > q end
    end
    return false
end

-- the newest Syncline anyone in the group has, newer than mine:
-- version ("0.18.0", or nil when only the protocol says newer), from whom
function U:Available()
    local mine = ns.VERSION
    local best, who, protoWho
    for _, p in ipairs(ns.PeerVersions and ns.PeerVersions() or {}) do
        if p.version and U.Newer(p.version, best or mine) then best, who = p.version, p.name end
        if p.newerProtocol then protoWho = protoWho or p.name end
    end
    local db = ns.db
    if db then
        -- remembered from earlier: until I have it myself
        if db.newestSeen and not U.Newer(db.newestSeen, mine) then db.newestSeen, db.newestFrom = nil, nil end
        if best and U.Newer(best, db.newestSeen or mine) then db.newestSeen, db.newestFrom = best, who end
        if not best and db.newestSeen then best, who = db.newestSeen, db.newestFrom end
    end
    if best then return best, who end
    if protoWho then return nil, protoWho end
end

function U:Text()
    local version, who = U:Available()
    if not who and not version then return nil end
    local v = version or L["a newer version"]
    return L.UPDATE_TEXT:format(who or "?", v, ns.VERSION)
end

-- short, for the group window and the strip
function U:Short()
    local version, who = U:Available()
    if not who and not version then return nil end
    return L.UPDATE_SHORT:format(version or L["a newer version"])
end

ns.Dialogs.SYNCLINE_UPDATE = {
    text = "%s",
    button1 = OKAY or "OK",
    button2 = L["Remind me later"],
    hasEditBox = true,
    editBoxWidth = 280,
    OnShow = function(self)
        local eb = self.editBox or self.EditBox
        if eb then
            eb:SetText(U.URL)
            eb:HighlightText()
            eb:SetFocus()
        end
    end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    OnCancel = function() lastNag = (GetTime and GetTime() or 0) end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

local shout
function U:Shout(text)
    if not shout then
        shout = CreateFrame("Frame", "SynclineShout", UIParent)
        shout:SetSize(900, 60)
        shout:SetPoint("TOP", UIParent, "TOP", 0, -220)
        shout:SetFrameStrata("HIGH")
        shout.text = shout:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
        shout.text:SetAllPoints()
        shout.text:SetTextColor(1, 0.3, 0.15)
        shout.text:SetShadowOffset(2, -2)
    end
    shout.text:SetText(text)
    shout:SetAlpha(1)
    shout:Show()
    shout.until_ = (GetTime and GetTime() or 0) + 8
    shout:SetScript("OnUpdate", function(self)
        local left = self.until_ - GetTime()
        if left <= 0 then self:Hide(); self:SetScript("OnUpdate", nil)
        elseif left < 2 then self:SetAlpha(left / 2) end
    end)
    U.shouted = text
end

function U:Nag(force)
    local text = U:Text()
    if not text then return false end
    local now = GetTime and GetTime() or 0
    if not force and lastNag and now - lastNag < AGAIN then return false end
    if InCombatLockdown and InCombatLockdown() then pendingCombat = true; return false end
    lastNag = now
    -- middle of the screen, like a raid warning (our own text: the game's
    -- raid warning frame stays untouched)
    U:Shout("Syncline: " .. U:Short())
    if PlaySound and SOUNDKIT then PlaySound(SOUNDKIT.RAID_WARNING or 8959) end
    ns.Print("|cffff3333" .. text .. "|r " .. U.URL)
    ns.ShowDialog("SYNCLINE_UPDATE", "|cffff3333Syncline|r\n\n" .. text .. "\n\n" .. L["Download (Ctrl+C to copy):"])
    return true
end

-- after a change in the group: nag when it's new or time again
local wasAvailable = false
function U:Check()
    local text = U:Text()
    if not text then wasAvailable = false; return end
    if not wasAvailable then
        wasAvailable = true
        U:Nag(true)
    else
        U:Nag(false)
    end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("GROUP_JOINED")
ev:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_REGEN_ENABLED" then
        if pendingCombat then pendingCombat = false; U:Nag(true) end
    elseif event == "GROUP_JOINED" then
        C_Timer.After(8, function() if U:Text() then U:Nag(true) end end)
    else
        -- remembered from the last session
        C_Timer.After(10, function() U:Check() end)
        if C_Timer.NewTicker then C_Timer.NewTicker(60, function() U:Check() end) end
    end
end)
