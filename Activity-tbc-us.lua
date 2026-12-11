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
	built = 1796957913,
	builtText = "2026-12-10 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 1, 0, 1, 34 },
			["Yodead|nightslayer"] = { 1, 0, 1, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 34 },
			["Yodead|nightslayer"] = { 11, 1, 16, 43 },
			["Gzlol|dreamscythe"] = { 1, 8, -42, 111 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 159 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 34 },
			["Yodead|nightslayer"] = { 11, 1, 16, 43 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 111 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 159 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 291 },
			["Triylz|nightslayer"] = { 1, 0, 2, 291 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 34 },
			["Yodead|nightslayer"] = { 11, 1, 16, 43 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 111 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 159 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 291 },
			["Triylz|nightslayer"] = { 1, 0, 2, 291 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 23, 28, -102, 111 },
			["Morepower|nightslayer"] = { 31, 10, 63, 34 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 1228 },
			["Ryanin|dreamscythe"] = { 13, 22, -107, 159 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 1191 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 1274 },
			["Yodead|nightslayer"] = { 12, 2, -2, 43 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 1371 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 1218 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 1218 },
			["Cream|nightslayer"] = { 5, 0, 9, 1415 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 1415 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 1011 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 1158 },
			["Deanski|nightslayer"] = { 2, 0, 5, 1160 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 1371 },
			["Execuite|nightslayer"] = { 2, 0, 12, 1011 },
			["Hardx|nightslayer"] = { 2, 0, 2, 1162 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 1011 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 1169 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 291 },
			["Triylz|nightslayer"] = { 1, 0, 2, 291 },
		},
	},
}

