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
	built = 1796227234,
	builtText = "2026-12-02 11:00 AM",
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
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 828 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 828 },
			["Savexx|shekzeer"] = { 13, 18, -25, 897 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 1228 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 1188 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 828 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 1008 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 1008 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 1023 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 1008 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1168 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 1078 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1177 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 1168 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1256 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1256 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 1078 },
			["Flárín|shekzeer"] = { 5, 5, 43, 1074 },
			["Xpa|everlook"] = { 1, 9, -85, 1116 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 1008 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1368 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 1100 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 1100 },
			["Batix|shekzeer"] = { 1, 6, -19, 1056 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 1107 },
			["Ivonsa|garalon"] = { 4, 3, 31, 1109 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1283 },
			["Satåna|garalon"] = { 7, 0, 47, 1066 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 1066 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1283 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 1008 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1188 },
			["Kream|shekzeer"] = { 4, 1, 55, 880 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1188 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1188 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1192 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1150 },
			["Yezze|garalon"] = { 1, 4, -32, 1151 },
			["Btix|shekzeer"] = { 1, 3, 21, 1205 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 1065 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1246 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 1065 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 1167 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1188 },
			["Betix|shekzeer"] = { 0, 2, -10, 1008 },
			["Idontflinch|garalon"] = { 2, 0, 19, 1008 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 1008 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1150 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 828 },
			["Cavitas|everlook"] = { 0, 1, -10, 1110 },
			["Commitment|shekzeer"] = { 0, 1, -9, 1066 },
			["Orestis|norushen"] = { 0, 1, -2, 1367 },
			["Xuen|everlook"] = { 0, 1, -9, 1008 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1368 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1368 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1350 },
			["Screwella|firemaw"] = { 0, 8, 0, 1368 },
			["Lazinka|norushen"] = { 6, 1, 23, 1368 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1368 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1395 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1386 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1395 },
		},
	},
}

