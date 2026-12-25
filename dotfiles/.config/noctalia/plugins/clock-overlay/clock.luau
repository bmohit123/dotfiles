-- Clock text only; the wave behind it is the bar's audio_visualizer widget.
-- Every option lives in plugin.toml; this script just reads and renders them.

local function setting(key, fallback)
  local value = noctalia.getConfig(key)
  if value == nil then
    return fallback
  end
  return value
end

local timeFormat     = setting("time_format", "{:%I:%M:%S %p}")
local fontSize       = setting("font_size", 16)
local fontFamily     = setting("font_family", "JetBrain mono")
local fontWeight     = setting("font_weight", "bold")
local color          = setting("color", "on_surface")
local align          = setting("align", "center")
local justify        = setting("justify", "center")
local updateInterval = setting("update_interval_ms", 250)

-- An empty font family means "use the bar's default font".
if fontFamily == "" then
  fontFamily = nil
end

noctalia.setUpdateInterval(updateInterval)

function update()
  layer.render(ui.row({ align = align, justify = justify, flexGrow = 1 }, {
    ui.label({
      text       = noctalia.formatTime(timeFormat),
      fontSize   = fontSize,
      fontFamily = fontFamily,
      fontWeight = fontWeight,
      color      = color,
    }),
  }))
end
