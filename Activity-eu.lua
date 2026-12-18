-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797627623,
	builtText = "2026-12-18 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 46 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 46 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 25 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 53 },
			["Challedge|garalon"] = { 1, 1, 5, 46 },
			["Elimia|garalon"] = { 1, 1, 5, 46 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 40 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 46 },
		},
		[2] = {
			["Exhale|hoptallus"] = { 14, 14, -8, 19 },
			["Holylax|garalon"] = { 11, 11, -11, 46 },
			["Lazinka|norushen"] = { 11, 11, -10, 46 },
			["Rbgme|norushen"] = { 11, 11, -8, 46 },
			["Screwedup|norushen"] = { 11, 11, -13, 46 },
			["Skorpiys|norushen"] = { 6, 6, -11, 46 },
			["Aramorth|mirage-raceway"] = { 5, 5, -6, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 46 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 46 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 25 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 53 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 60 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 99 },
			["Srtx|shekzeer"] = { 3, 1, 4, 80 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 130 },
			["Challedge|garalon"] = { 1, 1, 5, 46 },
			["Elimia|garalon"] = { 1, 1, 5, 46 },
			["Lemurians|garalon"] = { 0, 2, -2, 95 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 40 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 46 },
		},
		[2] = {
			["Exhale|hoptallus"] = { 14, 14, -8, 19 },
			["Holylax|garalon"] = { 11, 11, -11, 46 },
			["Lazinka|norushen"] = { 11, 11, -10, 46 },
			["Rbgme|norushen"] = { 11, 11, -8, 46 },
			["Screwedup|norushen"] = { 11, 11, -13, 46 },
			["Skorpiys|norushen"] = { 6, 6, -11, 46 },
			["Aramorth|mirage-raceway"] = { 5, 5, -6, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 46 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 46 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 25 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 53 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 60 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 99 },
			["Srtx|shekzeer"] = { 3, 1, 4, 80 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 130 },
			["Challedge|garalon"] = { 1, 1, 5, 46 },
			["Elimia|garalon"] = { 1, 1, 5, 46 },
			["Lemurians|garalon"] = { 0, 2, -2, 95 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 40 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 46 },
		},
		[2] = {
			["Exhale|hoptallus"] = { 14, 14, -8, 19 },
			["Holylax|garalon"] = { 11, 11, -11, 46 },
			["Lazinka|norushen"] = { 11, 11, -10, 46 },
			["Rbgme|norushen"] = { 11, 11, -8, 46 },
			["Screwedup|norushen"] = { 11, 11, -13, 46 },
			["Skorpiys|norushen"] = { 6, 6, -11, 46 },
			["Aramorth|mirage-raceway"] = { 5, 5, -6, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 46 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 46 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 25 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 53 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 60 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 99 },
			["Srtx|shekzeer"] = { 3, 1, 4, 80 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 130 },
			["Challedge|garalon"] = { 1, 1, 5, 46 },
			["Elimia|garalon"] = { 1, 1, 5, 46 },
			["Lemurians|garalon"] = { 0, 2, -2, 95 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 40 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 46 },
		},
		[2] = {
			["Exhale|hoptallus"] = { 14, 14, -8, 19 },
			["Holylax|garalon"] = { 11, 11, -11, 46 },
			["Lazinka|norushen"] = { 11, 11, -10, 46 },
			["Rbgme|norushen"] = { 11, 11, -8, 46 },
			["Screwedup|norushen"] = { 11, 11, -13, 46 },
			["Skorpiys|norushen"] = { 6, 6, -11, 46 },
			["Aramorth|mirage-raceway"] = { 5, 5, -6, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 20, 18, -40, 46 },
			["Doublecheese|shekzeer"] = { 9, 5, 0, 99 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 1400 },
			["Kobra|shekzeer"] = { 6, 6, 6, 1401 },
			["Biggestegoeu|shekzeer"] = { 8, 3, -33, 53 },
			["Karnex|shekzeer"] = { 7, 4, 24, 1306 },
			["Mythrugun|garalon"] = { 6, 5, 17, 1394 },
			["Tsukuyommi|garalon"] = { 6, 5, 17, 1395 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 1367 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 1312 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 1312 },
			["Rp|shekzeer"] = { 4, 3, 43, 1297 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 1350 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 46 },
			["Cõmbustz|shekzeer"] = { 1, 5, -27, 1427 },
			["Rainbowrider|shekzeer"] = { 1, 5, -28, 1426 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 25 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 1306 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 1278 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 1246 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 60 },
			["Srtx|shekzeer"] = { 3, 1, 4, 80 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 1385 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 130 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 1402 },
			["Challedge|garalon"] = { 1, 1, 5, 46 },
			["Elimia|garalon"] = { 1, 1, 5, 46 },
			["Lemurians|garalon"] = { 0, 2, -2, 95 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 40 },
			["Kream|shekzeer"] = { 1, 0, 5, 1126 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 46 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 946 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 1236 },
		},
		[2] = {
			["Exhale|hoptallus"] = { 14, 14, -8, 19 },
			["Holylax|garalon"] = { 11, 11, -11, 46 },
			["Lazinka|norushen"] = { 11, 11, -10, 46 },
			["Rbgme|norushen"] = { 11, 11, -8, 46 },
			["Screwedup|norushen"] = { 11, 11, -13, 46 },
			["Skorpiys|norushen"] = { 6, 6, -11, 46 },
			["Aramorth|mirage-raceway"] = { 5, 5, -6, 46 },
		},
	},
}

