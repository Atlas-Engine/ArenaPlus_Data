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
	built = 1796954312,
	builtText = "2026-12-10 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 1, 6, 51 },
			["Yodead|nightslayer"] = { 10, 1, 15, 51 },
			["Gzlol|dreamscythe"] = { 1, 8, -42, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 1, 6, 51 },
			["Yodead|nightslayer"] = { 10, 1, 15, 51 },
			["Gzlol|dreamscythe"] = { 1, 8, -42, 51 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 1, 6, 51 },
			["Yodead|nightslayer"] = { 10, 1, 15, 51 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 51 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 99 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 231 },
			["Triylz|nightslayer"] = { 1, 0, 2, 231 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 1, 6, 51 },
			["Yodead|nightslayer"] = { 10, 1, 15, 51 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 51 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 99 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 231 },
			["Triylz|nightslayer"] = { 1, 0, 2, 231 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 23, 28, -102, 51 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 1168 },
			["Morepower|nightslayer"] = { 30, 10, 62, 51 },
			["Ryanin|dreamscythe"] = { 13, 22, -107, 99 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 1131 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 1214 },
			["Yodead|nightslayer"] = { 13, 7, -28, 51 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 1311 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 1158 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 1158 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 1396 },
			["Cream|nightslayer"] = { 5, 0, 9, 1355 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 1355 },
			["Ferolp|nightslayer"] = { 4, 0, 70, 1428 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 951 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 1430 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 1098 },
			["Deanski|nightslayer"] = { 2, 0, 5, 1100 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 1311 },
			["Execuite|nightslayer"] = { 2, 0, 12, 951 },
			["Hardx|nightslayer"] = { 2, 0, 2, 1102 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 951 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 1109 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 231 },
			["Triylz|nightslayer"] = { 1, 0, 2, 231 },
		},
	},
}

