-- Hyprland loads this file when it is started without a config, and it prefers
-- it over hyprland.conf. HyDE loads it too, last, as the override layer below.
-- The block keeps the two apart: hyde.lua sets `hyde` on its first line, so it
-- runs only when this file is the entry point and HyDE has not been loaded.
-- Removing it leaves a session with a cursor and nothing else.
if not hyde then
	local share = os.getenv("XDG_DATA_HOME") or (os.getenv("HOME") .. "/.local/share")
	local entry = share .. "/hypr/hyde.lua"
	local handle = io.open(entry, "r")
	if not handle then
		error("HyDE is not installed at " .. entry .. ". Run install.sh -r, or point Hyprland at your own config.")
	end
	handle:close()
	dofile(entry)
end

-- Your Hyprland configuration. HyDE never overwrites this file.
--
-- It loads after HyDE's own binds, so settings here take precedence. Replacing
-- a bind needs more than that: see below. HyDE's defaults live in
-- ~/.local/share/hypr/lua/ and are overwritten on every update, so edits there
-- do not survive.
--
-- Adding a keybind:
--
--     hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(hyde.sh.gamelauncher()), {
--         description = "[Utilities] game launcher",
--     })
--
-- Replacing one of HyDE's: bind the same combination again and yours takes
-- over, but copy its flags across as well. A bind counts as the same one only
-- when its flags match, and `description` is not a flag — miss one and both
-- binds stay live on that combination. Copy the whole options table from
-- ~/.local/share/hypr/lua/key_binds.lua and change only what you need:
--
--     hl.bind("F9", hl.dsp.exec_cmd(hyde.sh.volumecontrol("-o", "m")), {
--         locked = true,
--         description = "[Hardware Controls|Audio] un/mute output",
--     })
--
-- Press SUPER + / to see what is actually loaded, your own binds included.
-- The full reference is KEYBINDINGS.md in the HyDE repository.
--
-- Other Lua files next to this one can be pulled in with require("name").

-- ============================================================
-- Fast, snappy animations
-- HyDE ships animation profiles under lua/animations/, but none was
-- selected (lua_state/animations.lua is absent), so Hyprland's slow
-- built-in defaults were in use. These overrides load last and win.
-- Lower "speed" = faster. Covers terminal/window open, close, move,
-- popups/tooltips (fadePopups), layer fades and workspace switching.
-- ============================================================
hl.curve("snappy", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1 } } })
hl.curve("snappyOut", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })

local function anim(leaf, speed, bezier, style)
	local opts = { leaf = leaf, enabled = true, speed = speed, bezier = bezier }
	if style ~= nil then
		opts.style = style
	end
	hl.animation(opts)
end

-- Windows: open / close / move
anim("windows", 3, "snappy", "popin 80%")
anim("windowsIn", 3, "snappy", "popin 80%")
anim("windowsOut", 2.5, "snappyOut", "popin 80%")
anim("windowsMove", 3, "snappy", "slide")

-- Generic + popup/layer fades (tooltips, rofi, notifications, menus)
anim("fade", 2, "snappy")
anim("fadeIn", 2, "snappy")
anim("fadeOut", 2, "snappy")
anim("fadeSwitch", 2, "snappy")
anim("fadeShadow", 2, "snappy")
anim("fadeDim", 2, "snappy")
anim("fadeLayers", 2, "snappy")
anim("fadeLayersIn", 2, "snappy")
anim("fadeLayersOut", 2, "snappy")
anim("fadePopups", 2, "snappy")
anim("fadePopupsIn", 2, "snappy")
anim("fadePopupsOut", 2, "snappy")

-- Workspaces / special workspace
anim("workspaces", 3, "snappy", "slide")
anim("workspacesIn", 3, "snappy", "slide")
anim("workspacesOut", 3, "snappy", "slide")
anim("specialWorkspace", 2.5, "snappy", "slidevert")
anim("specialWorkspaceIn", 2.5, "snappy", "slidevert")
anim("specialWorkspaceOut", 2.5, "snappy", "slidevert")

-- Border
anim("border", 1, "default")
