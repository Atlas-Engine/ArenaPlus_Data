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
	built = 1796950713,
	builtText = "2026-12-10 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 0, 7, -72, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 0, 7, -72, 39 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 171 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 171 },
			["Triylz|nightslayer"] = { 1, 0, 2, 171 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 0, 7, -72, 39 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 171 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 171 },
			["Triylz|nightslayer"] = { 1, 0, 2, 171 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 0, 7, -72, 39 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 171 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 171 },
			["Triylz|nightslayer"] = { 1, 0, 2, 171 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 33, -81, 171 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 1108 },
			["Ryanin|dreamscythe"] = { 13, 23, -114, 39 },
			["Morepower|nightslayer"] = { 20, 9, 56, 1108 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 1071 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 1154 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 1431 },
			["Tycat|nightslayer"] = { 15, 4, 10, 1431 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 1251 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 1098 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 1098 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 1336 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 1368 },
			["Yodead|nightslayer"] = { 3, 6, -43, 1110 },
			["Swackedx|dreamscythe"] = { 6, 1, -5, 1411 },
			["Cream|nightslayer"] = { 5, 0, 9, 1295 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 1295 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 891 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 1370 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 1038 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 1401 },
			["Deanski|nightslayer"] = { 2, 0, 5, 1040 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 1251 },
			["Execuite|nightslayer"] = { 2, 0, 12, 891 },
			["Hardx|nightslayer"] = { 2, 0, 2, 1042 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 891 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 1049 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 171 },
			["Triylz|nightslayer"] = { 1, 0, 2, 171 },
		},
	},
}

