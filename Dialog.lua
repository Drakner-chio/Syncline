-- Syncline: its own question and message windows.
--
-- Syncline used to ask through Blizzard's StaticPopup windows. An addon that
-- shows one leaves its traces on that window; when the game reuses it for
-- something protected (buying a bank tab, a confirm with a purchase), the
-- call is blocked: "Syncline tried to call the protected function ...".
-- So Syncline never touches StaticPopup any more. These windows take the
-- same kind of description, so the rest of the addon reads as before:
--
--   ns.Dialogs.NAME = { button1 = "Yes", button2 = "No",
--       OnAccept = function(self, data) end,
--       OnCancel = function(self, data, reason) end,   -- reason "clicked" for button 2
--       OnShow = function(self, data) end,
--       hasEditBox = true, showAlert = true }
--   ns.ShowDialog("NAME", text, data)    ns.HideDialog("NAME")

local ADDON, ns = ...
local L, T = ns.L, ns.Theme
local C = T.C

ns.Dialogs = {}
local frames = {}          -- [name] = window, made when first shown
local order = {}           -- shown windows, oldest first (for stacking)
local closing = {}         -- [window] = how it is being closed: accept, clicked, silent
local W = 360

local function Restack()
    local y = -140
    for _, f in ipairs(order) do
        f:ClearAllPoints()
        f:SetPoint("TOP", UIParent, "TOP", 0, y)
        y = y - (f:GetHeight() or 120) - 10
    end
end

local function Remove(f)
    for i, g in ipairs(order) do
        if g == f then table.remove(order, i); break end
    end
    Restack()
end

local function Close(f, how)
    if not f:IsShown() then return end
    closing[f] = how
    f:Hide()
end

local function Build(name)
    local f = T.Window("SynclineDialog_" .. name, "", W, 140)
    f:SetFrameStrata("DIALOG")
    f:SetToplevel(true)
    f.which = name
    f.alert = f:CreateTexture(nil, "ARTWORK")
    f.alert:SetSize(28, 28)
    f.alert:SetPoint("TOPLEFT", 14, -42)
    f.alert:SetTexture("Interface\\DialogFrame\\UI-Dialog-Icon-AlertNew")
    f.text = T.Text(f, "", 13, C.text)
    f.text:SetJustifyH("CENTER")
    f.text:SetWordWrap(true)
    f.editBox = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
    f.editBox:SetSize(W - 60, 22)
    f.editBox:SetAutoFocus(false)
    f.editBox:SetScript("OnEscapePressed", function() Close(f, "escape") end)
    f.editBox:SetScript("OnEnterPressed", function() Close(f, "accept") end)
    f.b1 = T.FlatButton(f, "", 130, 24)
    f.b1:SetPrimary(true)
    f.b1:SetScript("OnClick", function() Close(f, "accept") end)
    f.b2 = T.FlatButton(f, "", 130, 24)
    f.b2:SetScript("OnClick", function() Close(f, "clicked") end)
    -- the × and Escape close it like "No"
    f:SetScript("OnHide", function(self)
        local how = closing[self] or "escape"
        closing[self] = nil
        Remove(self)
        local d = ns.Dialogs[self.which]
        if not d then return end
        if how == "accept" then
            if d.OnAccept then d.OnAccept(self, self.data) end
        elseif how ~= "silent" and d.OnCancel then
            d.OnCancel(self, self.data, how)
        end
    end)
    frames[name] = f
    return f
end

function ns.ShowDialog(name, text, data)
    local d = ns.Dialogs[name]
    if not d then return end
    local f = frames[name] or Build(name)
    if f:IsShown() then Close(f, "silent") end
    f.data = data
    local left = d.showAlert and 52 or 20
    f.alert:SetShown(d.showAlert and true or false)
    f.text:ClearAllPoints()
    f.text:SetPoint("TOPLEFT", left, -44)
    f.text:SetPoint("TOPRIGHT", -20, -44)
    f.text:SetText(text or "")
    local th = f.text.GetStringHeight and f.text:GetStringHeight()
    th = (type(th) == "number" and th > 0) and th or 40
    local y = -44 - th - 14
    if d.hasEditBox then
        f.editBox:ClearAllPoints()
        f.editBox:SetPoint("TOP", f, "TOP", 0, y)
        f.editBox:SetText("")
        f.editBox:Show()
        y = y - 32
    else
        f.editBox:Hide()
    end
    f.b1:SetText(d.button1 or (OKAY or "OK"))
    f.b1:ClearAllPoints()
    f.b2:ClearAllPoints()
    if d.button2 then
        f.b2:SetText(d.button2)
        f.b1:SetPoint("TOPRIGHT", f, "TOP", -4, y)
        f.b2:SetPoint("TOPLEFT", f, "TOP", 4, y)
        f.b2:Show()
    else
        f.b1:SetPoint("TOP", f, "TOP", 0, y)
        f.b2:Hide()
    end
    f:SetHeight(-y + 24 + 14)
    order[#order + 1] = f
    f:Show()
    Restack()
    if d.OnShow then d.OnShow(f, data) end
    if PlaySound and SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPEN then pcall(PlaySound, SOUNDKIT.IG_MAINMENU_OPEN) end
    return f
end

-- close without answering (a newer question replaces it)
function ns.HideDialog(name)
    local f = frames[name]
    if f and f:IsShown() then Close(f, "silent") end
end

function ns.DialogShown(name)
    local f = frames[name]
    return f and f:IsShown() and true or false
end
