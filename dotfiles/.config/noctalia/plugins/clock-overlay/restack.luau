--!nonstrict
-- restack.luau - keeps the clock layer above the bar.
--
-- The clock layer starts hidden (visible = false in plugin.toml). This service
-- shows it once at login, and now also watches Umbriel's layer event stream.
--
-- Why the event stream is needed: the old version only restacked once. When
-- the bar is recreated later (theme change, config reload, monitor hotplug),
-- it is mapped again and ends up on top of the clock, so the clock disappears.
-- The `layers` snapshot from Umbriel is in stacking order, so we can spot that
-- the clock is listed before a `noctalia-bar-*` surface and re-map it.

local LAYER_ID           = "clock"
local CLOCK_NS           = "noctalia-plugin:mb41/clock-overlay:clock"
local BAR_NS_PREFIX      = "noctalia-bar-"
local RESTACK_DEBOUNCE_MS = 750
local PERIODIC_CHECK_SECONDS = 10

local delay = tonumber(noctalia.getConfig("restack_delay_seconds")) or 3
local seconds = 0
local pending = true
local lastRestackMs = 0

local function restack(reason)
  -- hide/show are asynchronous and emit more layer events. Debounce so a
  -- burst of events cannot queue a pile of remaps.
  local now = noctalia.nowMs() or 0
  if now - lastRestackMs < RESTACK_DEBOUNCE_MS then
    return
  end
  lastRestackMs = now

  local hideOk, hideErr = pcall(noctalia.layer.hide, LAYER_ID)
  if not hideOk then
    noctalia.log(`clock-overlay: layer.hide failed: {tostring(hideErr)}`)
  end

  local showOk, showErr = pcall(noctalia.layer.show, LAYER_ID)
  if showOk then
    noctalia.log(`clock-overlay: clock layer shown ({reason})`)
  else
    noctalia.log(`clock-overlay: layer.show failed: {tostring(showErr)}`)
  end
end

-- true when the clock surface appears before any bar surface in the snapshot.
local function clockBehindBar(layers)
  if type(layers) ~= "table" then
    return false
  end

  local clockIndex, barIndex = nil, nil
  for i, layer in ipairs(layers) do
    if type(layer) == "table" then
      local ns = layer.namespace or ""
      if ns == CLOCK_NS and clockIndex == nil then
        clockIndex = i
      end
      if string.sub(ns, 1, #BAR_NS_PREFIX) == BAR_NS_PREFIX and barIndex == nil then
        barIndex = i
      end
    end
  end

  return clockIndex ~= nil and barIndex ~= nil and clockIndex < barIndex
end

-- Accept both the subscribed event shape ({ event = "layers", data = [...] })
-- and the bare array returned by `umbriel layers --json` (periodic check).
local function onLayersSnapshot(line, reason)
  local ok, message = pcall(noctalia.json.decode, line)
  if not ok or type(message) ~= "table" then
    return
  end
  local layers = message.event == "layers" and message.data or message
  if clockBehindBar(layers) then
    restack(reason)
  end
end

-- Umbriel sends the current snapshot as the first message, so a clock that is
-- already hidden behind the bar when this service starts gets fixed too.
local streamStarted = noctalia.runStream("umbriel subscribe layers", function(line)
  onLayersSnapshot(line, "layer order")
end)
if not streamStarted then
  noctalia.log("clock-overlay: umbriel layer stream unavailable; using periodic check")
end

-- Safety net: still ask every 10 seconds in case the stream dies or the
-- compositor does not send a layers event for a particular bar reload.
noctalia.setUpdateInterval(1000)

function update()
  seconds += 1

  if seconds % PERIODIC_CHECK_SECONDS == 0 then
    local accepted = noctalia.runAsync({ "umbriel", "layers", "--json" }, function(result)
      if result and result.exitCode == 0 then
        onLayersSnapshot(result.stdout, "periodic check")
      end
    end)
    if not accepted then
      noctalia.log("clock-overlay: periodic layer check could not start")
    end
  end

  if pending and seconds >= delay then
    pending = false
    restack("login")
  end
end

function onConfigChanged()
  delay = tonumber(noctalia.getConfig("restack_delay_seconds")) or 3
  seconds = 0
  pending = true
end

-- Manual repair/debug: noctalia msg plugin mb41/clock-overlay:restack all restack
function onIpc(event)
  if event == "restack" then
    restack("ipc")
  end
end
