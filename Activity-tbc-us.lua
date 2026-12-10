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
	built = 1796893114,
	builtText = "2026-12-10 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 148 },
			["Gzlol|dreamscythe"] = { 6, 11, -74, 111 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 111 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 134 },
			["Morepower|nightslayer"] = { 13, 1, 48, 148 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 138 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 138 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 78 },
			["Deanski|nightslayer"] = { 2, 0, 5, 80 },
			["Hardx|nightslayer"] = { 2, 0, 2, 82 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 89 },
			["Yodead|nightslayer"] = { 1, 1, -18, 150 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 19, -57, 111 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 148 },
			["Morepower|nightslayer"] = { 20, 9, 56, 148 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 111 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 134 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 194 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 291 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 138 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 138 },
			["Cream|nightslayer"] = { 5, 0, 9, 335 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 335 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 78 },
			["Deanski|nightslayer"] = { 2, 0, 5, 80 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 291 },
			["Hardx|nightslayer"] = { 2, 0, 2, 82 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 89 },
			["Yodead|nightslayer"] = { 1, 1, -18, 150 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 111 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 148 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 134 },
			["Morepower|nightslayer"] = { 20, 9, 56, 148 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 111 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 194 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 471 },
			["Tycat|nightslayer"] = { 15, 4, 10, 471 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 503 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 291 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 138 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 138 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 376 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 408 },
			["Yodead|nightslayer"] = { 3, 6, -43, 150 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 451 },
			["Cream|nightslayer"] = { 5, 0, 9, 335 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 484 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 335 },
			["Willinek|nightslayer"] = { 0, 5, -28, 504 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 651 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 410 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 78 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 441 },
			["Deanski|nightslayer"] = { 2, 0, 5, 80 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 291 },
			["Hardx|nightslayer"] = { 2, 0, 2, 82 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 89 },
			["Creationw|nightslayer"] = { 0, 1, -21, 651 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 111 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 148 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 134 },
			["Morepower|nightslayer"] = { 20, 9, 56, 148 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 111 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 194 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 471 },
			["Tycat|nightslayer"] = { 15, 4, 10, 471 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 503 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 291 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 138 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 138 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 376 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 408 },
			["Yodead|nightslayer"] = { 3, 6, -43, 150 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 451 },
			["Cream|nightslayer"] = { 5, 0, 9, 335 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 484 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 335 },
			["Willinek|nightslayer"] = { 0, 5, -28, 504 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 651 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 410 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 78 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 441 },
			["Deanski|nightslayer"] = { 2, 0, 5, 80 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 291 },
			["Hardx|nightslayer"] = { 2, 0, 2, 82 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 89 },
			["Creationw|nightslayer"] = { 0, 1, -21, 651 },
		},
	},
}

