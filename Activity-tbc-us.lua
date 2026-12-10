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
	built = 1796878717,
	builtText = "2026-12-09 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 8, 17, 51 },
			["Couchman|dreamscythe"] = { 16, 7, 39, 51 },
			["Morepower|nightslayer"] = { 7, 8, 8, 51 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 51 },
			["Ryanin|dreamscythe"] = { 4, 7, -37, 51 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 51 },
			["Xpectdeath|nightslayer"] = { 5, 3, 10, 51 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 8, 17, 51 },
			["Couchman|dreamscythe"] = { 16, 7, 39, 51 },
			["Morepower|nightslayer"] = { 7, 8, 8, 51 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 51 },
			["Ryanin|dreamscythe"] = { 4, 7, -37, 51 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 51 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 136 },
			["Xpectdeath|nightslayer"] = { 5, 3, 10, 51 },
			["Yodead|nightslayer"] = { 2, 5, -25, 124 },
			["Cream|nightslayer"] = { 5, 0, 9, 95 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 95 },
			["Ferolp|nightslayer"] = { 4, 0, 70, 168 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 170 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 21, -4, 51 },
			["Couchman|dreamscythe"] = { 25, 19, 80, 51 },
			["Ryanin|dreamscythe"] = { 9, 12, -88, 51 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 231 },
			["Tycat|nightslayer"] = { 15, 4, 10, 231 },
			["Morepower|nightslayer"] = { 7, 8, 8, 51 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 51 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 51 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 136 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 168 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 211 },
			["Xpectdeath|nightslayer"] = { 5, 3, 10, 51 },
			["Yodead|nightslayer"] = { 2, 5, -25, 124 },
			["Cream|nightslayer"] = { 5, 0, 9, 95 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 244 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 95 },
			["Willinek|nightslayer"] = { 0, 5, -28, 264 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 170 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 201 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 51 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 263 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 21, -4, 51 },
			["Couchman|dreamscythe"] = { 25, 19, 80, 51 },
			["Ryanin|dreamscythe"] = { 12, 12, -79, 51 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 231 },
			["Tycat|nightslayer"] = { 15, 4, 10, 231 },
			["Morepower|nightslayer"] = { 7, 8, 8, 51 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 51 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 263 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 51 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 136 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 168 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 211 },
			["Xpectdeath|nightslayer"] = { 5, 3, 10, 51 },
			["Yodead|nightslayer"] = { 2, 5, -25, 124 },
			["Cream|nightslayer"] = { 5, 0, 9, 95 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 244 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 95 },
			["Willinek|nightslayer"] = { 0, 5, -28, 264 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 411 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 170 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 201 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 51 },
			["Creationw|nightslayer"] = { 0, 1, -21, 411 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 21, -4, 51 },
			["Couchman|dreamscythe"] = { 25, 19, 80, 51 },
			["Ryanin|dreamscythe"] = { 12, 12, -79, 51 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 231 },
			["Tycat|nightslayer"] = { 15, 4, 10, 231 },
			["Morepower|nightslayer"] = { 7, 8, 8, 51 },
			["Swackedx|dreamscythe"] = { 11, 2, -20, 211 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 51 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 263 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 51 },
			["Cutelilgirl|dreamscythe"] = { 8, 2, 10, 244 },
			["Duudah|nightslayer"] = { 4, 6, -38, 1378 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 136 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 168 },
			["Xpectdeath|nightslayer"] = { 5, 3, 10, 51 },
			["Yodead|nightslayer"] = { 2, 5, -25, 124 },
			["Cream|nightslayer"] = { 5, 0, 9, 95 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 95 },
			["Willinek|nightslayer"] = { 0, 5, -28, 264 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 411 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 170 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 201 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 51 },
			["Creationw|nightslayer"] = { 0, 1, -21, 411 },
		},
	},
}

