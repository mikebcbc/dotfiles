-- Home Ultrawide on HDMI or USB-C
-- hypr-sticky-hdr: keeps the monitor in HDR while any HDR game is running,
-- reverts to SDR when the last one exits. No flicker on workspace switch.
require("hypr.sticky_hdr").setup({
	monitor = {
		output = MONITOR1,
		mode = "5120x1440@240",
		position = "auto",
		scale = "auto",
		bitdepth = 10,
		vrr = 2,
	},
	sdr = {
		monitor = { cm = "dp3" },
		config = { render = { cm_auto_hdr = 0 } },
	},
	hdr = {
		monitor = { cm = "hdr", sdrbrightness = 1.5, sdrsaturation = 1.4 },
		config = { render = { cm_auto_hdr = 0 } },
	},
})

hl.monitor({
	output = MONITOR2,
	mode = "5120x1440@240",
	position = "auto",
	scale = "auto",
	cm = "srgb",
})

-- Fallback: any other monitor
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "1",
})

-- Figure out what to do with laptop monitor (closed/opened)
sync_laptop_monitor(nil, nil, true)
