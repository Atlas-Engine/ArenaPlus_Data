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
	built = 1798498755,
	builtText = "2026-12-28 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Сократ|anniversary"] = { 5, 9, -80, 43 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 21 },
			["Darkmid|spineshatter"] = { 2, 1, 7, 46 },
			["Matteex|spineshatter"] = { 2, 1, 8, 38 },
			["Mblol|spineshatter"] = { 0, 1, -13, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 7, 12, -73, 46 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 164 },
			["Сократ|anniversary"] = { 5, 9, -80, 43 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 94 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 164 },
			["Primár|spineshatter"] = { 7, 6, -13, 94 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 164 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 75 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 164 },
			["Queterror|spineshatter"] = { 6, 4, 18, 164 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 21 },
			["Matteex|spineshatter"] = { 5, 4, 33, 38 },
			["Icehell|spineshatter"] = { 5, 3, -10, 164 },
			["Scratm|spineshatter"] = { 3, 5, -66, 164 },
			["Koeter|spineshatter"] = { 3, 0, 18, 170 },
			["Tamár|spineshatter"] = { 3, 0, 19, 170 },
			["Mblol|spineshatter"] = { 0, 1, -13, 56 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 7, 12, -73, 46 },
			["Mblol|spineshatter"] = { 14, 5, 69, 56 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 164 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 255 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 224 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 270 },
			["Icehell|spineshatter"] = { 9, 7, -69, 164 },
			["Сократ|anniversary"] = { 5, 9, -80, 43 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 94 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 164 },
			["Primár|spineshatter"] = { 7, 6, -13, 94 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 164 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 75 },
			["Luxani|spineshatter"] = { 3, 7, -30, 261 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 164 },
			["Queterror|spineshatter"] = { 6, 4, 18, 164 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 21 },
			["Weavex|spineshatter"] = { 3, 7, -27, 189 },
			["Zeby|spineshatter"] = { 6, 4, -76, 187 },
			["Fbiopenop|spineshatter"] = { 8, 1, 89, 283 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 344 },
			["Matteex|spineshatter"] = { 5, 4, 33, 38 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 240 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 186 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 329 },
			["Quernx|spineshatter"] = { 4, 4, -2, 313 },
			["Scratm|spineshatter"] = { 3, 5, -66, 164 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 232 },
			["Koeter|spineshatter"] = { 3, 0, 18, 170 },
			["Tamár|spineshatter"] = { 3, 0, 19, 170 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 7, 12, -73, 46 },
			["Mblol|spineshatter"] = { 14, 5, 69, 56 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 164 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 255 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 224 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 270 },
			["Icehell|spineshatter"] = { 9, 7, -69, 164 },
			["Fbiopenop|spineshatter"] = { 12, 3, 110, 283 },
			["Сократ|anniversary"] = { 5, 9, -80, 43 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 94 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 164 },
			["Primár|spineshatter"] = { 7, 6, -13, 94 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 164 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 75 },
			["Luxani|spineshatter"] = { 3, 7, -30, 261 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 164 },
			["Queterror|spineshatter"] = { 6, 4, 18, 164 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 21 },
			["Weavex|spineshatter"] = { 3, 7, -27, 189 },
			["Zeby|spineshatter"] = { 6, 4, -76, 187 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 344 },
			["Matteex|spineshatter"] = { 5, 4, 33, 38 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 240 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 186 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 329 },
			["Quernx|spineshatter"] = { 4, 4, -2, 313 },
			["Scratm|spineshatter"] = { 3, 5, -66, 164 },
			["Guzimir|spineshatter"] = { 2, 1, 8, 232 },
			["Koeter|spineshatter"] = { 3, 0, 18, 170 },
			["Tamár|spineshatter"] = { 3, 0, 19, 170 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 28, 23, 144, 283 },
			["Mblol|spineshatter"] = { 25, 18, 69, 56 },
			["Stupidänimal|spineshatter"] = { 23, 16, -15, 21 },
			["Quernx|spineshatter"] = { 21, 16, 1, 313 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 1293 },
			["Guzimir|spineshatter"] = { 13, 14, 53, 232 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 46 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 164 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 255 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 224 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 270 },
			["Icehell|spineshatter"] = { 9, 7, -69, 164 },
			["Сократ|anniversary"] = { 5, 9, -80, 43 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 94 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 164 },
			["Primár|spineshatter"] = { 7, 6, -13, 94 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 164 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 75 },
			["Luxani|spineshatter"] = { 3, 7, -30, 261 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 1244 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 164 },
			["Queterror|spineshatter"] = { 6, 4, 18, 164 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 1244 },
			["Weavex|spineshatter"] = { 3, 7, -27, 189 },
			["Zeby|spineshatter"] = { 6, 4, -76, 187 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 344 },
			["Matteex|spineshatter"] = { 5, 4, 33, 38 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 240 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 186 },
			["Nutcracky|spineshatter"] = { 4, 4, 13, 329 },
			["Scratm|spineshatter"] = { 3, 5, -66, 164 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 1424 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 1424 },
			["Koeter|spineshatter"] = { 3, 0, 18, 170 },
			["Tamár|spineshatter"] = { 3, 0, 19, 170 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 1424 },
		},
	},
}

