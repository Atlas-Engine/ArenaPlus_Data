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
	built = 1796882313,
	builtText = "2026-12-10 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Xpectdeath|nightslayer"] = { 12, 0, 54, 14 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 8, 17, 111 },
			["Couchman|dreamscythe"] = { 16, 7, 39, 111 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 14 },
			["Morepower|nightslayer"] = { 7, 8, 8, 111 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 111 },
			["Ryanin|dreamscythe"] = { 4, 7, -37, 111 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 111 },
			["Cream|nightslayer"] = { 5, 0, 9, 155 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 155 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 21, -4, 111 },
			["Couchman|dreamscythe"] = { 25, 19, 80, 111 },
			["Ryanin|dreamscythe"] = { 9, 12, -88, 111 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 14 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 291 },
			["Tycat|nightslayer"] = { 15, 4, 10, 291 },
			["Morepower|nightslayer"] = { 7, 8, 8, 111 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 111 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 111 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 196 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 228 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 271 },
			["Yodead|nightslayer"] = { 2, 5, -25, 184 },
			["Cream|nightslayer"] = { 5, 0, 9, 155 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 304 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 155 },
			["Willinek|nightslayer"] = { 0, 5, -28, 324 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 230 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 261 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 111 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 323 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 21, -4, 111 },
			["Couchman|dreamscythe"] = { 25, 19, 80, 111 },
			["Ryanin|dreamscythe"] = { 12, 12, -79, 111 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 14 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 291 },
			["Tycat|nightslayer"] = { 15, 4, 10, 291 },
			["Morepower|nightslayer"] = { 7, 8, 8, 111 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 111 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 323 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 111 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 196 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 228 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 271 },
			["Yodead|nightslayer"] = { 2, 5, -25, 184 },
			["Cream|nightslayer"] = { 5, 0, 9, 155 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 304 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 155 },
			["Willinek|nightslayer"] = { 0, 5, -28, 324 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 471 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 230 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 261 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 111 },
			["Creationw|nightslayer"] = { 0, 1, -21, 471 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 21, -4, 111 },
			["Couchman|dreamscythe"] = { 25, 19, 80, 111 },
			["Ryanin|dreamscythe"] = { 12, 12, -79, 111 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 14 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 291 },
			["Tycat|nightslayer"] = { 15, 4, 10, 291 },
			["Morepower|nightslayer"] = { 7, 8, 8, 111 },
			["Notwzbx|dreamscythe"] = { 4, 7, -15, 111 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 323 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 111 },
			["Duudah|nightslayer"] = { 4, 6, -38, 1438 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 196 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 228 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 271 },
			["Yodead|nightslayer"] = { 2, 5, -25, 184 },
			["Cream|nightslayer"] = { 5, 0, 9, 155 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 304 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 155 },
			["Willinek|nightslayer"] = { 0, 5, -28, 324 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 471 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 230 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 261 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 111 },
			["Creationw|nightslayer"] = { 0, 1, -21, 471 },
		},
	},
}

