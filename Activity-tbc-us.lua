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
	built = 1797382712,
	builtText = "2026-12-15 07:58 PM",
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
			["Gzlol|dreamscythe"] = { 24, 24, -58, 1071 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 1074 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 1071 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 1129 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 1152 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 1152 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 1167 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 1071 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 1411 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 1064 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 1086 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 1257 },
			["Tycat|nightslayer"] = { 8, 1, 24, 1258 },
			["Arpx|nightslayer"] = { 7, 1, -13, 1068 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 1066 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 1251 },
			["Mopz|nightslayer"] = { 2, 3, -2, 1269 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 1153 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 1189 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 1188 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 1188 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 1175 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 1184 },
		},
	},
}

