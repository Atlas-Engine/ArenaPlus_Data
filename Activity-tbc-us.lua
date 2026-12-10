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
	built = 1796943512,
	builtText = "2026-12-10 05:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doobmax|nightslayer"] = { 1, 0, 2, 51 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 51 },
			["Triylz|nightslayer"] = { 1, 0, 2, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doobmax|nightslayer"] = { 1, 0, 2, 51 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 51 },
			["Triylz|nightslayer"] = { 1, 0, 2, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doobmax|nightslayer"] = { 1, 0, 2, 51 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 51 },
			["Triylz|nightslayer"] = { 1, 0, 2, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doobmax|nightslayer"] = { 1, 0, 2, 51 },
			["Gzlol|dreamscythe"] = { 0, 1, -3, 51 },
			["Triylz|nightslayer"] = { 1, 0, 2, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 33, -81, 51 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 988 },
			["Ryanin|dreamscythe"] = { 18, 20, -86, 974 },
			["Morepower|nightslayer"] = { 20, 9, 56, 988 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 951 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 1034 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 1311 },
			["Tycat|nightslayer"] = { 15, 4, 10, 1311 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 1131 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 978 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 978 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 1216 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 1248 },
			["Yodead|nightslayer"] = { 3, 6, -43, 990 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 1291 },
			["Cream|nightslayer"] = { 5, 0, 9, 1175 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 1324 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 1175 },
			["Willinek|nightslayer"] = { 0, 5, -28, 1344 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 771 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 1250 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 918 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 1281 },
			["Deanski|nightslayer"] = { 2, 0, 5, 920 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 1131 },
			["Execuite|nightslayer"] = { 2, 0, 12, 771 },
			["Hardx|nightslayer"] = { 2, 0, 2, 922 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 771 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 1343 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 929 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 51 },
			["Triylz|nightslayer"] = { 1, 0, 2, 51 },
		},
	},
}

