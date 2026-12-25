-- GTA San Andreas Definitive Edition — 4x3 Quick-Tap Fullscreen Cheat Grid (Hammerspoon)
-- Trigger: F8 or Ctrl + Alt + C (Windows keyboard) • Esc to close

local AUTO_UNPAUSE = false

-- Ordered for fast muscle memory: panic/survival buttons right on Row 1
local cheats = {
  -- Row 1: Survival & World
  { group = "player",   tag = "HEALTH",   label = "Inf. Health",     code = "baguvix" },
  { group = "player",   tag = "POLICE",   label = "Clear Wanted",    code = "asnaeb" },
  { group = "player",   tag = "STATS",    label = "Max Veh. Stats",  code = "naturaltalent" },
  { group = "world",    tag = "WEATHER",  label = "Very Sunny",      code = "icikpyh" },

  -- Row 2: Combat & Air
  { group = "weapons",  tag = "SET 2",    label = "Pro Weapons",     code = "professionalskit" },
  { group = "weapons",  tag = "SET 3",    label = "Nutter Weapons",  code = "uzumymw" },
  { group = "weapons",  tag = "AMMO",     label = "Inf. Ammo",       code = "fullclip" },
  { group = "vehicles", tag = "SPAWN",    label = "Jetpack",         code = "rocketman" },

  -- Row 3: Vehicles, Physics & Time
  { group = "vehicles", tag = "SPAWN",    label = "Bloodring",       code = "oldspeeddemon" },
  { group = "vehicles", tag = "GRIP",     label = "Car Hop & Grip",  code = "sticklikeglue" },
  { group = "vehicles", tag = "FLY",      label = "Flying Cars",     code = "chittychittybangbang" },
  { group = "world",    tag = "TIME",     label = "Fast Clock",      code = "ysohnul" },
}

-- Fast, reliable game-friendly typing using hs.eventtap.keyStroke (hold time in microseconds).
-- Finishes short codes in ~0.2s so pressing WASD right after clicking rarely interrupts the cheat buffer.
local KEY_HOLD_US  = 8000    -- 8ms key hold (enough for games to poll without feeling sluggish)
local KEY_GAP_SEC  = 0.018   -- 18ms pause between letters
local START_DELAY  = 0.12    -- nonactivating menu never steals focus, so minimal wait needed

local cheatQueue = {}
local isTyping = false

local function processQueue()
  if isTyping or #cheatQueue == 0 then return end
  isTyping = true
  local code = table.remove(cheatQueue, 1)
  local i = 1

  local function pressNext()
    if i > #code then
      hs.timer.doAfter(0.18, function()
        isTyping = false
        processQueue()
      end)
      return
    end

    local ch = code:sub(i, i)
    local ok, err = pcall(function()
      hs.eventtap.keyStroke({}, ch, KEY_HOLD_US)
    end)
    if not ok then
      isTyping = false
      hs.alert.show("Cheat error: " .. tostring(err), 3)
      return
    end

    i = i + 1
    hs.timer.doAfter(KEY_GAP_SEC, pressNext)
  end

  pressNext()
end

local function enqueueCheat(code)
  table.insert(cheatQueue, code)
  processQueue()
end

local function jsonEscape(s)
  return (s:gsub('\\', '\\\\'):gsub('"', '\\"'))
end

local tilesHtml = {}
for _, c in ipairs(cheats) do
  table.insert(tilesHtml, string.format([[
    <button class="tile tile-%s" onclick="pick('%s', '%s')">
      <div class="top">
        <span class="dot"></span>
        <span class="tag">%s</span>
      </div>
      <div class="label">%s</div>
      <div class="code">%s</div>
    </button>
  ]], c.group, c.code, jsonEscape(c.label), c.tag, c.label, string.upper(c.code)))
end

local menuHtml = [[
<!doctype html>
<html>
<head>
<meta charset="utf-8" />
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; user-select: none; }
  html, body {
    background: transparent;
    font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", sans-serif;
    color: #f1f5f2;
    overflow: hidden;
    height: 100vh;
  }
  .panel {
    width: 100%;
    height: 100vh;
    background: rgba(10, 14, 11, 0.94);
    border: 1.5px solid rgba(34, 197, 94, 0.55);
    border-radius: 16px;
    padding: 12px 14px 13px;
    box-shadow: 0 24px 60px rgba(0, 0, 0, 0.7);
    display: flex;
    flex-direction: column;
    gap: 10px;
  }
  .header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 2px;
  }
  .title-wrap { display: flex; align-items: baseline; gap: 10px; }
  .header h1 {
    font-size: 13.5px;
    font-weight: 800;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: #4ade80;
  }
  .hint {
    font-size: 10.5px;
    color: #829489;
  }
  .close {
    background: rgba(255, 255, 255, 0.07);
    border: 1px solid rgba(255, 255, 255, 0.12);
    color: #cbd5cf;
    border-radius: 7px;
    width: 24px;
    height: 24px;
    font-size: 15px;
    line-height: 1;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
  }
  .close:hover { background: rgba(239, 68, 68, 0.28); color: #fca5a5; }

  .grid {
    flex: 1;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    grid-template-rows: repeat(3, 1fr);
    gap: 8px;
  }
  .tile {
    border-radius: 11px;
    padding: 9px 10px;
    text-align: left;
    cursor: pointer;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(255, 255, 255, 0.09);
    transition: transform 0.08s ease, background 0.12s ease, border-color 0.12s ease;
    overflow: hidden;
  }
  .tile:active { transform: scale(0.96); }

  .top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 6px;
  }
  .dot {
    width: 7px;
    height: 7px;
    border-radius: 99px;
    flex-shrink: 0;
  }
  .tag {
    font-size: 8.5px;
    font-weight: 800;
    letter-spacing: 0.07em;
    opacity: 0.85;
  }
  .label {
    font-size: 13.5px;
    font-weight: 700;
    color: #f4f7f5;
    line-height: 1.15;
    margin-top: 2px;
  }
  .code {
    font-size: 9px;
    font-family: ui-monospace, monospace;
    color: #8fa096;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    margin-top: 2px;
  }

  /* Group color coding */
  .tile-player { border-color: rgba(34, 197, 94, 0.28); }
  .tile-player .dot { background: #4ade80; box-shadow: 0 0 8px #4ade8088; }
  .tile-player .tag { color: #4ade80; }
  .tile-player:hover { background: rgba(34, 197, 94, 0.18); border-color: rgba(74, 222, 128, 0.8); }

  .tile-weapons { border-color: rgba(239, 68, 68, 0.28); }
  .tile-weapons .dot { background: #f87171; box-shadow: 0 0 8px #f8717188; }
  .tile-weapons .tag { color: #f87171; }
  .tile-weapons:hover { background: rgba(239, 68, 68, 0.18); border-color: rgba(248, 113, 113, 0.8); }

  .tile-vehicles { border-color: rgba(56, 189, 248, 0.28); }
  .tile-vehicles .dot { background: #38bdf8; box-shadow: 0 0 8px #38bdf888; }
  .tile-vehicles .tag { color: #7dd3fc; }
  .tile-vehicles:hover { background: rgba(56, 189, 248, 0.18); border-color: rgba(125, 211, 252, 0.8); }

  .tile-world { border-color: rgba(234, 179, 8, 0.28); }
  .tile-world .dot { background: #facc15; box-shadow: 0 0 8px #facc1588; }
  .tile-world .tag { color: #facc15; }
  .tile-world:hover { background: rgba(234, 179, 8, 0.18); border-color: rgba(250, 204, 21, 0.8); }
</style>
</head>
<body>
  <div class="panel">
    <div class="header">
      <div class="title-wrap">
        <h1>GTA SA Quick Cheats</h1>
        <span class="hint">1-Click • F8 / Ctrl+Alt+C • Esc to close</span>
      </div>
      <button class="close" onclick="closeMenu()" title="Close (Esc)">×</button>
    </div>

    <div class="grid">
      ]] .. table.concat(tilesHtml, "\n") .. [[
    </div>
  </div>
  <script>
    function pick(code, label) {
      window.webkit.messageHandlers.cheatHandler.postMessage({ action: "pick", code: code, label: label });
    }
    function closeMenu() {
      window.webkit.messageHandlers.cheatHandler.postMessage({ action: "close" });
    }
  </script>
</body>
</html>
]]

local PANEL_W, PANEL_H = 680, 290

local menuView = nil
local lastApp = nil
local isOpen = false
local escapeHotkey = nil

local function hideCheatMenu()
  if menuView then
    menuView:hide()
  end
  isOpen = false
  if escapeHotkey then
    escapeHotkey:disable()
  end
end

escapeHotkey = hs.hotkey.new({}, "escape", function()
  hideCheatMenu()
  if lastApp and hs.application.frontmostApplication() ~= lastApp then
    lastApp:activate()
  end
end)

local userContent = hs.webview.usercontent.new("cheatHandler")
userContent:setCallback(function(message)
  local body = message.body
  if type(body) ~= "table" then return end

  hideCheatMenu()

  if lastApp and hs.application.frontmostApplication() ~= lastApp then
    lastApp:activate()
  end

  if body.action == "pick" and body.code then
    hs.alert.show("⚡ " .. (body.label or body.code), 1.2)
    hs.timer.doAfter(START_DELAY, function()
      if AUTO_UNPAUSE then
        hs.eventtap.keyStroke({}, "escape", 0)
        hs.timer.doAfter(0.25, function()
          enqueueCheat(body.code)
        end)
      else
        enqueueCheat(body.code)
      end
    end)
  end
end)

local function centeredRect()
  local screenFrame = hs.screen.mainScreen():fullFrame()
  return hs.geometry.rect(
    screenFrame.x + (screenFrame.w - PANEL_W) / 2,
    screenFrame.y + (screenFrame.h - PANEL_H) / 2,
    PANEL_W,
    PANEL_H
  )
end

local function ensureMenu()
  if menuView then return menuView end

  menuView = hs.webview.new(centeredRect(), { developerExtrasEnabled = false }, userContent)
  menuView:windowStyle({ "borderless", "nonactivating" })
  menuView:transparent(true)
  menuView:shadow(false)
  -- Float above fullscreen game Spaces on macOS without stealing focus
  menuView:level(hs.drawing.windowLevels.popUpMenu)
  menuView:behaviorAsLabels({ "canJoinAllSpaces", "fullScreenAuxiliary" })
  menuView:html(menuHtml)
  return menuView
end

local function toggleCheatMenu()
  local wv = ensureMenu()
  if isOpen then
    hideCheatMenu()
    if lastApp and hs.application.frontmostApplication() ~= lastApp then
      lastApp:activate()
    end
  else
    lastApp = hs.application.frontmostApplication()
    wv:frame(centeredRect())
    wv:show()
    isOpen = true
    escapeHotkey:enable()
  end
end

-- Toggle clickable 4x3 quick-tap grid over fullscreen games
hs.hotkey.bind({ "ctrl", "alt" }, "c", toggleCheatMenu)
hs.hotkey.bind({}, "f8", toggleCheatMenu)
