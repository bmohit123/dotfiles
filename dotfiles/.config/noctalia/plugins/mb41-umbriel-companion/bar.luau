--!nonstrict
-- Umbriel Companion bar widget - the focused layout, an open scratchpad, or the
-- active keybind submap, using the same symbols as the old mode-indicator
-- plugin.
--
-- Click opens the panel; a scroll flick cycles scrolling → dwindle → master → stacking.
-- Every compositor call goes through the service, so several bars on several
-- outputs still share one event stream.

local LAYOUT_ORDER = { "scrolling", "dwindle", "master", "stacking" }
local DEFAULT_LAYOUT_LABELS = {
  scrolling = "⇆",
  dwindle = "◲",
  master = "▤",
  stacking = "",
}
local DEFAULT_SCRATCHPAD_LABEL = "⬚"
local DEFAULT_UNKNOWN_LABEL = "?"

local LAYOUT_KEYS = {
  scrolling = "layout.scrolling",
  dwindle = "layout.dwindle",
  master = "layout.master",
  stacking = "layout.stacking",
}

local snapshot = { available = false, workspaces = {}, submap_ready = false }
local hasTooltip = false

-- Read one setting declared in plugin.toml. The default in the manifest is
-- normally returned, but the fallback keeps the widget alive if a key is
-- removed or the plugin is loaded without its manifest.
local function setting(key, fallback)
  local value = noctalia.getConfig(key)
  if value == nil then
    return fallback
  end
  return value
end

local function layoutLabel(layout)
  return noctalia.tr(LAYOUT_KEYS[layout] or "layout.unknown")
end

local function submapLabel(submap)
  if type(submap) == "string" and submap ~= "" then
    return submap
  end
  return noctalia.tr("submap.default")
end

-- Same priority as the old mode-indicator plugin:
--   1. active keybind submap
--   2. a visible scratchpad window
--   3. focused workspace layout
--   4. unknown, briefly before the first event arrives
local function modeLabel()
  local submap = snapshot.submap
  if type(submap) == "string" and submap ~= "" then
    return submap
  end

  if snapshot.scratchpad_visible == true then
    return setting("scratchpad_label", DEFAULT_SCRATCHPAD_LABEL)
  end

  local focused = snapshot.focused
  local layout = focused ~= nil and focused.layout or nil
  if type(layout) == "string" and layout ~= "" then
    local labels = setting("layout_labels", DEFAULT_LAYOUT_LABELS)
    if type(labels) ~= "table" then
      labels = DEFAULT_LAYOUT_LABELS
    end
    return labels[layout] or layout
  end

  return setting("unknown_label", DEFAULT_UNKNOWN_LABEL)
end

local function updateTooltip(focused)
  if focused == nil then
    if type(snapshot.error) == "string" and snapshot.error ~= "" then
      barWidget.setTooltip(snapshot.error)
      hasTooltip = true
      return
    end
    if hasTooltip then
      barWidget.clearTooltip()
      hasTooltip = false
    end
    return
  end

  local rows = {
    { key = noctalia.tr("tooltip.workspace"), value = `{focused.output} · {focused.name}` },
    { key = noctalia.tr("tooltip.layout"), value = layoutLabel(focused.layout) },
  }
  if type(snapshot.submap) == "string" and snapshot.submap ~= "" then
    table.insert(rows, { key = noctalia.tr("tooltip.submap"), value = submapLabel(snapshot.submap) })
  end
  if snapshot.scratchpad_visible == true then
    table.insert(rows, { key = noctalia.tr("tooltip.scratchpad"), value = setting("scratchpad_label", DEFAULT_SCRATCHPAD_LABEL) })
  end
  barWidget.setTooltip(rows)
  hasTooltip = true
end

local function render()
  -- The plugin only means anything on an Umbriel session: take no bar space
  -- anywhere else instead of showing a dead label.
  if snapshot.available ~= true then
    updateTooltip(nil)
    barWidget.setVisible(false)
    return
  end
  barWidget.setVisible(true)

  local prefix = setting("label_prefix", "[ ")
  local suffix = setting("label_suffix", " ]")
  local container = barWidget.isVertical() and ui.column or ui.row
  barWidget.render(container({
    gap = setting("gap", 0),
    align = setting("align", "center"),
    justify = setting("justify", "center"),
  }, {
    ui.label({
      text = prefix .. modeLabel() .. suffix,
      fontSize = setting("font_size", 15),
      fontWeight = setting("font_weight", "bold"),
      color = setting("color", "primary"),
      maxLines = setting("max_lines", 1),
    }),
  }))

  updateTooltip(snapshot.focused)
end

function update()
  render()
end

function onClick()
  noctalia.togglePanel("mb41/umbriel-companion:panel")
end

function onScroll(_axis, steps, startsGesture)
  -- One step per flick: cycling a layout per wheel notch would fly past the
  -- layout the user aimed for.
  if not startsGesture or noctalia.getConfig("scroll_cycles_layout") ~= true then
    return
  end

  local focused = snapshot.focused
  if focused == nil then
    return
  end

  local index = 1
  for i, layout in ipairs(LAYOUT_ORDER) do
    if layout == focused.layout then
      index = i
      break
    end
  end

  local delta = steps >= 0 and 1 or -1
  local target = LAYOUT_ORDER[((index - 1 + delta) % #LAYOUT_ORDER) + 1]
  noctalia.state.set("umbriel.request", { request = { action = "workspace-set-layout", layout = target } })
end

noctalia.state.watch("umbriel.state", function(value)
  if type(value) == "table" then
    snapshot = value
    render()
  end
end)

snapshot = noctalia.state.get("umbriel.state") or snapshot
render()
