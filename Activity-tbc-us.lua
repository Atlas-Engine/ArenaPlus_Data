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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1797375514,
	builtText = "2026-12-15 05:58 PM",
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
			["Gzlol|dreamscythe"] = { 24, 24, -58, 951 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 954 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 951 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 1009 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 1032 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 1137 },
			["Tycat|nightslayer"] = { 15, 1, 49, 1138 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 1032 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 1047 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 951 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 1292 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 944 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 966 },
			["Arpx|nightslayer"] = { 7, 1, -13, 949 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 946 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 1131 },
			["Mopz|nightslayer"] = { 2, 3, -2, 1149 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 1033 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 1069 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 1068 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 1068 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 1055 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 1064 },
		},
	},
}

