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
	built = 1796230823,
	builtText = "2026-12-02 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 887 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 887 },
			["Savexx|shekzeer"] = { 13, 18, -25, 956 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 1288 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 1247 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 887 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 1067 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 1067 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 1082 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 1067 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1228 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 1137 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1237 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 1228 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1316 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1316 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 1138 },
			["Flárín|shekzeer"] = { 5, 5, 43, 1133 },
			["Xpa|everlook"] = { 1, 9, -85, 1176 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 1067 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1427 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 1160 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 1160 },
			["Batix|shekzeer"] = { 1, 6, -19, 1116 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 1167 },
			["Ivonsa|garalon"] = { 4, 3, 31, 1168 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1343 },
			["Satåna|garalon"] = { 7, 0, 47, 1126 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 1126 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1343 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 1067 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1247 },
			["Kream|shekzeer"] = { 4, 1, 55, 940 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1247 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1247 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1252 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1210 },
			["Yezze|garalon"] = { 1, 4, -32, 1211 },
			["Btix|shekzeer"] = { 1, 3, 21, 1265 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 1125 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1306 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 1125 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 1227 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1247 },
			["Betix|shekzeer"] = { 0, 2, -10, 1067 },
			["Idontflinch|garalon"] = { 2, 0, 19, 1067 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 1067 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1210 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 887 },
			["Cavitas|everlook"] = { 0, 1, -10, 1170 },
			["Commitment|shekzeer"] = { 0, 1, -9, 1126 },
			["Orestis|norushen"] = { 0, 1, -2, 1427 },
			["Xuen|everlook"] = { 0, 1, -9, 1067 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1427 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1427 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1410 },
			["Screwella|firemaw"] = { 0, 8, 0, 1427 },
			["Lazinka|norushen"] = { 6, 1, 23, 1427 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1427 },
		},
	},
}

