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
	built = 1796889513,
	builtText = "2026-12-10 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 6, 11, -74, 51 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 51 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 88 },
			["Gzlol|dreamscythe"] = { 6, 11, -74, 51 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 51 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 74 },
			["Morepower|nightslayer"] = { 13, 1, 48, 88 },
			["Xpectdeath|nightslayer"] = { 12, 0, 54, 134 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 78 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 78 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 29 },
			["Yodead|nightslayer"] = { 1, 1, -18, 90 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 19, -57, 51 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 88 },
			["Morepower|nightslayer"] = { 20, 9, 56, 88 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 51 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 74 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 134 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 231 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 78 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 78 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 316 },
			["Yodead|nightslayer"] = { 3, 6, -43, 90 },
			["Cream|nightslayer"] = { 5, 0, 9, 275 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 275 },
			["Ferolp|nightslayer"] = { 4, 0, 70, 348 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 350 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 231 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 29 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 51 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 88 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 74 },
			["Morepower|nightslayer"] = { 20, 9, 56, 88 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 51 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 134 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 411 },
			["Tycat|nightslayer"] = { 15, 4, 10, 411 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 443 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 231 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 78 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 78 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 316 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 348 },
			["Yodead|nightslayer"] = { 3, 6, -43, 90 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 391 },
			["Cream|nightslayer"] = { 5, 0, 9, 275 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 424 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 275 },
			["Willinek|nightslayer"] = { 0, 5, -28, 444 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 591 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 350 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 381 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 231 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 29 },
			["Creationw|nightslayer"] = { 0, 1, -21, 591 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 51 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 88 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 74 },
			["Morepower|nightslayer"] = { 20, 9, 56, 88 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 51 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 134 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 411 },
			["Tycat|nightslayer"] = { 15, 4, 10, 411 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 443 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 231 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 78 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 78 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 316 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 348 },
			["Yodead|nightslayer"] = { 3, 6, -43, 90 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 391 },
			["Cream|nightslayer"] = { 5, 0, 9, 275 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 424 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 275 },
			["Willinek|nightslayer"] = { 0, 5, -28, 444 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 591 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 350 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 381 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 231 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 29 },
			["Creationw|nightslayer"] = { 0, 1, -21, 591 },
		},
	},
}

