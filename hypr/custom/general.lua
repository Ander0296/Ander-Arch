hl.config({
	general = { layout = "dwindle" }, -- layout por defecto; scrolling queda solo en workspaces 9 y 10
	-- scrolling = {
	-- 	fullscreen_on_one_column = true,
	-- 	column_width = 1.0,
	-- 	wrap_swapcol = false,
	-- },
	input = {
		kb_layout = "us",
		kb_variant = "dvorak-alt-intl", -- variante dvorak con teclas internacionales en AltGr
		kb_options = "caps:escape_shifted_capslock", -- Bloq Mayús = Esc (para Vim); Shift + Bloq Mayús = Bloq Mayús de siempre
		numlock_by_default = true,
		repeat_rate = 50, -- repeticiones por segundo al sostener una tecla
		repeat_delay = 300, -- ms antes de que empiece la repetición
		focus_on_close = 2, -- al cerrar ventana, foco va a la más recientemente usada
		touchpad = {
			natural_scroll = false, -- scroll tradicional
			clickfinger_behavior = true, -- 1/2/3 dedos = clic izq/der/medio
			scroll_factor = 0.3, -- scroll más lento con dos dedos
		},
	},

	decoration = {
		blur = {
			enabled = false, -- apagado total del blur, para la prueba
			xray = false,
		},
	},

	cursor = {
		inactive_timeout = 3, -- esconde el cursor tras 3 s quieto; borra el cursor congelado de la TV espejo (queda al reconectarse o volver del bloqueo)
	},
})

-- Scratchpads: qué app abrir cuando se crea cada workspace especial vacío.
-- Reemplaza al viejo on_created_empty de workspace_rule (deprecado en Hyprland 0.57).
local scratchpads = {
	["special:terminal"] = { -- scratchpad de terminal
		cmd = "kitty --app-id scratch_term",
		rules = { float = true, size = "900 550", center = true }, -- kitty flotante y centrada
	},
	["special:typing"] = { -- scratchpad de ttyper
		cmd = "kitty --class typing-practice -e bash ~/.config/hypr/scripts/ttyper-random.sh", -- elige una frase al azar
		rules = { float = true, size = "1000 400", center = true },
	},
	["special:music"] = { -- scratchpad de Zuno (YouTube Music)
		cmd = "zuno",
		rules = { float = true, size = "1200 800", center = true },
	},
}

hl.on("workspace.created", function(ws) -- se dispara cada vez que nace un workspace
	local pad = scratchpads[ws.name] -- ¿es uno de mis scratchpads?
	if pad and ws.is_empty then -- solo si está vacío (igual que hacía on_created_empty)
		local rules = { workspace = ws.name } -- la ventana va a ese workspace especial
		for k, v in pairs(pad.rules) do -- y suma float/size/center
			rules[k] = v
		end
		hl.exec_cmd(pad.cmd, rules) -- lanza la app con esas reglas
	end
end)

for name in pairs(scratchpads) do
	hl.workspace_rule({
		workspace = name,
		persistent = false, -- se destruye al cerrar la app, así el próximo toggle la vuelve a abrir
	})
end

hl.workspace_rule({
	workspace = "9", -- workspace 9 (tecla SUPER+9)
	layout = "scrolling", -- excepción: acá sí usamos scrolling, reemplaza el "dwindle" global solo acá
})

hl.workspace_rule({
	workspace = "10", -- workspace 10 (tecla SUPER+0, porque el bucle usa i % 10)
	layout = "scrolling",
})
