-- Syncline: public interface for other addons ("plugins"), the global
-- SynclineAPI. A plugin talks to the group through Syncline and shows up in
-- Syncline's group window (a card) and in the strip at the RestedXP window
-- (lines). Syncline draws both in its own look; plugins only hand over text.
--
--   local api = SynclineAPI
--   if api and api.VERSION >= 1 then
--       api.Register("Sideline", {
--           title = "Side quests",                       -- card title and switch label
--           onMessage = function(sender, payload) end,   -- a group member's message
--           onRequest = function() end,                  -- someone (re)joined: send your state again
--           rows = function(snap) return { { text = "...", tip = { "..." }, onClick = fn }, ... } end,
--           dock = function(snap) return { { text = "...", tip = "...", onClick = fn }, ... } end,
--           views = { full = true, quests = true },      -- group-window views that show the card
--           dockDefault = true,                          -- strip lines on by default
--       })
--       api.Send("Sideline", "payload", "status")     -- to the group (waits for the end of combat);
--                                                     -- a newer message in the same slot replaces a waiting one
--   end
--
-- Messages travel as A^<protocol>^<plugin>^<payload>; Syncline versions
-- without this file ignore them. The payload may contain ^, but no line
-- breaks or "|" escape sequences, and the whole message stays within 255 bytes
-- (api.MaxPayload(name)). Senders never get their own messages back.
-- snap is Syncline's snapshot: { inGroup, isLeader, members = { { name, class,
-- me, lead, state, connected, ... } } }.

local ADDON, ns = ...

local API = { VERSION = 1 }
local P = { list = {}, byName = {} }
ns.Plugins = P

local NAME_PATTERN = "^[%w_]+$"

local function Call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a = pcall(fn, ...)
    if not ok then
        if ns.db and ns.db.debug and geterrorhandler then geterrorhandler()(a) end
        return nil
    end
    return a
end

function API.Register(name, def)
    if type(name) ~= "string" or not name:find(NAME_PATTERN) or #name > 24 then return false end
    if type(def) ~= "table" then return false end
    local p = P.byName[name]
    if not p then
        p = { name = name, key = "p:" .. name }
        P.byName[name] = p
        P.list[#P.list + 1] = p
    end
    p.title = type(def.title) == "string" and def.title or name
    p.onMessage, p.onRequest, p.rows, p.dock = def.onMessage, def.onRequest, def.rows, def.dock
    p.views = type(def.views) == "table" and def.views or { full = true, quests = true }
    p.dockDefault = def.dockDefault ~= false
    if ns.GroupWindow and ns.GroupWindow.AddPlugin then ns.GroupWindow:AddPlugin(p) end
    if ns.Dock and ns.Dock.AddPlugin then ns.Dock:AddPlugin(p) end
    return true
end

function API.MaxPayload(name)
    return ns.MAX_MESSAGE - #("A^0^" .. tostring(name) .. "^") - 2
end

-- Returns true when queued (false: not registered, too long, or no group).
-- slot (optional): a still waiting message of this plugin in the same slot is
-- replaced by this one; different slots wait side by side.
function API.Send(name, payload, slot)
    if not P.byName[name] then return false end
    payload = tostring(payload or "")
    if payload:find("[\r\n|]") or #payload > API.MaxPayload(name) then return false end
    if not ns.Core.InGroup() then return false end
    return ns.SendKeyed("A:" .. name .. ":" .. tostring(slot or ""), "A", name, payload) and true or false
end

function API.InGroup() return ns.Core.InGroup() end
function API.IsLeader() return ns.Core.IsLeader() end

-- The group's guide (leader's pick) and mine: { id, group, name } or nil.
-- id is language-independent (GuideMap.lua) when Syncline knows the guide.
local function CopyGuide(g)
    if not g then return nil end
    return { id = g.id, group = g.group, name = g.name, label = ns.Core.GuideLabel(g) }
end
function API.GroupGuide() return CopyGuide(ns.Core.GroupGuide()) end
function API.MyGuide() return CopyGuide(ns.Core.MyGuide()) end

-- Group members as Syncline sees them (a copy of the snapshot's list).
function API.Members()
    local out = {}
    local snap = ns.Snapshot()
    for i, m in ipairs(snap.members or {}) do
        out[i] = { name = m.name, class = m.class, me = m.me, lead = m.lead, state = m.state,
                   connected = m.connected, step = m.step, total = m.total }
    end
    return out
end

-- Ask Syncline to redraw its window and strip (new data arrived).
function API.Changed() if ns.Changed then ns.Changed() end end

function API.SynclineVersion() return ns.VERSION end

-- internal -----------------------------------------------------------------
function P.Dispatch(name, payload, sender)
    local p = P.byName[name]
    if p then Call(p.onMessage, sender, payload) end
end

function P.Request()
    for _, p in ipairs(P.list) do Call(p.onRequest) end
end

function P.Rows(p, snap)
    local rows = Call(p.rows, snap)
    return type(rows) == "table" and rows or {}
end

function P.DockLines(p, snap)
    local lines = Call(p.dock, snap)
    return type(lines) == "table" and lines or {}
end

SynclineAPI = API
