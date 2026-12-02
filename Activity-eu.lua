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
	built = 1796220040,
	builtText = "2026-12-02 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 4, 1, 19, 708 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 708 },
			["Ithildrin|mirage-raceway"] = { 2, 3, -2, 708 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 708 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 708 },
			["Savexx|shekzeer"] = { 13, 18, -25, 777 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 1109 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 1068 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 708 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 888 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 888 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 903 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 888 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1048 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 958 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1057 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 958 },
			["Flárín|shekzeer"] = { 7, 5, 47, 954 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 1049 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1136 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1136 },
			["Xpa|everlook"] = { 1, 9, -85, 996 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 888 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1248 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 980 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 980 },
			["Batix|shekzeer"] = { 1, 6, -19, 936 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 987 },
			["Ivonsa|garalon"] = { 4, 3, 31, 989 },
			["Kream|shekzeer"] = { 4, 3, 53, 761 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1163 },
			["Satåna|garalon"] = { 7, 0, 47, 946 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 946 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1163 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 888 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1068 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1068 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1068 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1072 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1030 },
			["Yezze|garalon"] = { 1, 4, -32, 1031 },
			["Btix|shekzeer"] = { 1, 3, 21, 1085 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 945 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1126 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 945 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 1047 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1068 },
			["Betix|shekzeer"] = { 0, 2, -10, 888 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1396 },
			["Idontflinch|garalon"] = { 2, 0, 19, 888 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 888 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1031 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 708 },
			["Cavitas|everlook"] = { 0, 1, -10, 990 },
			["Commitment|shekzeer"] = { 0, 1, -9, 947 },
			["Orestis|norushen"] = { 0, 1, -2, 1247 },
			["Xuen|everlook"] = { 0, 1, -9, 888 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1248 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1248 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1230 },
			["Screwella|firemaw"] = { 0, 8, 0, 1248 },
			["Lazinka|norushen"] = { 6, 1, 23, 1248 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1248 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1275 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1266 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1275 },
		},
	},
}

