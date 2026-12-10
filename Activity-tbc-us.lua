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
	built = 1796885910,
	builtText = "2026-12-10 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 28 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 14 },
			["Morepower|nightslayer"] = { 13, 1, 48, 28 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 18 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 18 },
			["Yodead|nightslayer"] = { 1, 1, -18, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 23, 17, 11, 28 },
			["Morepower|nightslayer"] = { 20, 9, 56, 28 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 14 },
			["Gzlol|dreamscythe"] = { 16, 8, 17, 170 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 73 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 170 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 170 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 18 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 18 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 170 },
			["Yodead|nightslayer"] = { 1, 1, -18, 30 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 32, 29, 52, 28 },
			["Gzlol|dreamscythe"] = { 25, 21, -4, 170 },
			["Morepower|nightslayer"] = { 20, 9, 56, 28 },
			["Ryanin|dreamscythe"] = { 13, 16, -42, 14 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 73 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 350 },
			["Tycat|nightslayer"] = { 15, 4, 10, 350 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 170 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 170 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 18 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 18 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 256 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 288 },
			["Yodead|nightslayer"] = { 3, 6, -43, 30 },
			["Swackedx|dreamscythe"] = { 6, 1, -5, 331 },
			["Cream|nightslayer"] = { 5, 0, 9, 215 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 215 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 290 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 321 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 170 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 32, 29, 52, 28 },
			["Gzlol|dreamscythe"] = { 25, 21, -4, 170 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 14 },
			["Morepower|nightslayer"] = { 20, 9, 56, 28 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 73 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 350 },
			["Tycat|nightslayer"] = { 15, 4, 10, 350 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 170 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 383 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 170 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 18 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 18 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 256 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 288 },
			["Yodead|nightslayer"] = { 3, 6, -43, 30 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 331 },
			["Cream|nightslayer"] = { 5, 0, 9, 215 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 364 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 215 },
			["Willinek|nightslayer"] = { 0, 5, -28, 384 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 530 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 290 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 321 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 170 },
			["Creationw|nightslayer"] = { 0, 1, -21, 530 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 32, 29, 52, 28 },
			["Gzlol|dreamscythe"] = { 25, 21, -4, 170 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 14 },
			["Morepower|nightslayer"] = { 20, 9, 56, 28 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 73 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 350 },
			["Tycat|nightslayer"] = { 15, 4, 10, 350 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 170 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 383 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 170 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 18 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 18 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 256 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 288 },
			["Yodead|nightslayer"] = { 3, 6, -43, 30 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 331 },
			["Cream|nightslayer"] = { 5, 0, 9, 215 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 364 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 215 },
			["Willinek|nightslayer"] = { 0, 5, -28, 384 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 530 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 290 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 321 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 170 },
			["Creationw|nightslayer"] = { 0, 1, -21, 530 },
		},
	},
}

