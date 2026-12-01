local colors = require("config.colors")

hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 3,
		border_size = 2,
		extend_border_grab_area = 10,
		resize_on_border = true,
		col = {
			active_border = colors.primary,
			inactive_border = colors.surface,
		},
		layout = "master",
	},
	group = {
		col = {
			border_active = colors.secondary,
			border_inactive = colors.surface,
			border_locked_active = colors.error,
			border_locked_inactive = colors.surface,
		},
		groupbar = {
			text_color = colors.on_secondary,
			text_color_inactive = colors.on_surface,
			text_color_locked_active = colors.on_error,
			text_color_locked_inactive = colors.on_surface,
			col = {
				active = colors.secondary,
				inactive = colors.surface,
				locked_active = colors.error,
				locked_inactive = colors.surface,
			},
		},
	},
	decoration = {
		dim_special = 0.3,
		rounding = 6,
		active_opacity = 0.95,
		inactive_opacity = 0.85,
		fullscreen_opacity = 1,
		blur = {
			enabled = false,
		},
	},
})
