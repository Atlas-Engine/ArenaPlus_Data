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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1798495155,
	builtText = "2026-12-28 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 5, 9, -61, 34 },
			["Imgæy|spineshatter"] = { 6, 6, -29, 34 },
			["Primár|spineshatter"] = { 6, 6, -26, 34 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 104 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 164 },
			["Darkmid|spineshatter"] = { 5, 11, -80, 34 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 34 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 104 },
			["Primár|spineshatter"] = { 7, 6, -13, 34 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 104 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 15 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 104 },
			["Queterror|spineshatter"] = { 6, 4, 18, 104 },
			["Weavex|spineshatter"] = { 3, 7, -27, 129 },
			["Zeby|spineshatter"] = { 6, 4, -76, 127 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 180 },
			["Icehell|spineshatter"] = { 5, 3, -10, 104 },
			["Scratm|spineshatter"] = { 3, 5, -66, 104 },
			["Matteex|spineshatter"] = { 3, 3, 25, 64 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 172 },
			["Koeter|spineshatter"] = { 3, 0, 18, 110 },
			["Mblol|spineshatter"] = { 2, 1, -2, 172 },
			["Tamár|spineshatter"] = { 3, 0, 19, 110 },
			["Lôlgroundit|spineshatter"] = { 1, 1, 0, 126 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 4, 82, 172 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 104 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 195 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 164 },
			["Darkmid|spineshatter"] = { 5, 11, -80, 34 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 210 },
			["Icehell|spineshatter"] = { 9, 7, -69, 104 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 223 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 34 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 104 },
			["Primár|spineshatter"] = { 7, 6, -13, 34 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 104 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 15 },
			["Luxani|spineshatter"] = { 3, 7, -30, 201 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 104 },
			["Queterror|spineshatter"] = { 6, 4, 18, 104 },
			["Weavex|spineshatter"] = { 3, 7, -27, 129 },
			["Zeby|spineshatter"] = { 6, 4, -76, 127 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 284 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 180 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 126 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 269 },
			["Quernx|spineshatter"] = { 4, 4, -2, 253 },
			["Scratm|spineshatter"] = { 3, 5, -66, 104 },
			["Matteex|spineshatter"] = { 3, 3, 25, 64 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 172 },
			["Koeter|spineshatter"] = { 3, 0, 18, 110 },
			["Tamár|spineshatter"] = { 3, 0, 19, 110 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 4, 82, 172 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 104 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 195 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 164 },
			["Darkmid|spineshatter"] = { 5, 11, -80, 34 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 210 },
			["Icehell|spineshatter"] = { 9, 7, -69, 104 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 223 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 34 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 104 },
			["Primár|spineshatter"] = { 7, 6, -13, 34 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 104 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 15 },
			["Luxani|spineshatter"] = { 3, 7, -30, 201 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 104 },
			["Queterror|spineshatter"] = { 6, 4, 18, 104 },
			["Weavex|spineshatter"] = { 3, 7, -27, 129 },
			["Zeby|spineshatter"] = { 6, 4, -76, 127 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 284 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 180 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 126 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 269 },
			["Quernx|spineshatter"] = { 4, 4, -2, 253 },
			["Scratm|spineshatter"] = { 3, 5, -66, 104 },
			["Matteex|spineshatter"] = { 3, 3, 25, 64 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 172 },
			["Koeter|spineshatter"] = { 3, 0, 18, 110 },
			["Tamár|spineshatter"] = { 3, 0, 19, 110 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 28, 23, 144, 223 },
			["Mblol|spineshatter"] = { 25, 17, 82, 172 },
			["Quernx|spineshatter"] = { 21, 16, 1, 253 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 1233 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 1374 },
			["Guzimir|spineshatter"] = { 13, 14, 53, 172 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 104 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 195 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 164 },
			["Darkmid|spineshatter"] = { 5, 11, -80, 34 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 210 },
			["Icehell|spineshatter"] = { 9, 7, -69, 104 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 34 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 104 },
			["Primár|spineshatter"] = { 7, 6, -13, 34 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 104 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 15 },
			["Luxani|spineshatter"] = { 3, 7, -30, 201 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 1184 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 104 },
			["Queterror|spineshatter"] = { 6, 4, 18, 104 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 1184 },
			["Weavex|spineshatter"] = { 3, 7, -27, 129 },
			["Zeby|spineshatter"] = { 6, 4, -76, 127 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 284 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 180 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 126 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 269 },
			["Scratm|spineshatter"] = { 3, 5, -66, 104 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 1364 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 1364 },
			["Matteex|spineshatter"] = { 3, 3, 25, 64 },
			["Koeter|spineshatter"] = { 3, 0, 18, 110 },
			["Tamár|spineshatter"] = { 3, 0, 19, 110 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 1364 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 1384 },
		},
	},
}

