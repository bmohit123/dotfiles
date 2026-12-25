-- shader-cycle.lua
-- Cycles through the shader presets that ship with this config.
-- Bound to g / Shift+g in input.conf, and also exposed as the
-- "Video > Shaders > Cycle shader presets" uosc menu item.
--
-- Order is deliberate: cheap sharpening/upscaling first, then live action,
-- then the heavier NNEDI3 and anime chains. SSimDownscaler is not in the
-- cycle because it only applies when downscaling; [4K-Downscaling] owns that
-- case automatically.
--
-- Profiles are applied with apply-profile + restore so options such as
-- linear-downscaling do not leak from one preset into the next.

local presets = {
    { name = 'Off (built-in scaler)', profile = nil },
    { name = 'SSimSuperRes (cheap sharp upscaler)', profile = 'SSimSuperRes' },
    { name = 'FSRCNNX 8 + adaptive sharpen (HD live action)', profile = 'FSRCNNX' },
    { name = 'RAVU-Zoom r3 + adaptive sharpen (very sharp)', profile = 'Ravu-Zoom' },
    { name = 'NNEDI3 nns32 + adaptive sharpen (SD live action)', profile = 'NNEDI3' },
    { name = 'NNEDI3 nns64 + adaptive sharpen (stronger SD)', profile = 'NNEDI3+' },
    { name = 'NNEDI3 + FSRCNNX 16 (very low-res live action)', profile = 'FSRCNNX+' },
    { name = 'Anime4K KrigBilateral + Clamp + Restore', profile = 'Anime4K' },
}

local current_profile = nil
local index = 1

local function find_preset(profile)
    for i, preset in ipairs(presets) do
        if preset.profile == profile then
            return i
        end
    end
end

local function apply_index(i)
    -- Restore the options changed by the previously applied preset.
    if current_profile then
        mp.commandv('apply-profile', current_profile, 'restore')
        current_profile = nil
    end

    -- Deterministic baseline: every preset except SSimDownscaler wants
    -- linear downscaling on; the profile sets it to no when required.
    mp.set_property('linear-downscaling', 'yes')
    mp.command('change-list glsl-shaders clr all')

    index = i
    local preset = presets[index]
    if preset.profile then
        mp.commandv('apply-profile', preset.profile)
        current_profile = preset.profile
    end

    mp.osd_message(string.format('Shaders %d/%d: %s', index, #presets, preset.name), 2)
end

local function step(direction)
    local next_index = ((index - 1 + direction) % #presets) + 1
    apply_index(next_index)
end

mp.add_key_binding(nil, 'cycle', function() step(1) end)
mp.add_key_binding(nil, 'prev', function() step(-1) end)

mp.register_script_message('cycle', function() step(1) end)
mp.register_script_message('prev', function() step(-1) end)
mp.register_script_message('apply', function(profile)
    local i = find_preset(profile)
    if i then
        apply_index(i)
    else
        mp.msg.warn('Unknown shader preset: ' .. tostring(profile))
    end
end)
