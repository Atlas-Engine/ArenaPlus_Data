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
	built = 1796896713,
	builtText = "2026-12-10 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 6, 11, -74, 171 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 171 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 138 },
			["Deanski|nightslayer"] = { 2, 0, 5, 140 },
			["Hardx|nightslayer"] = { 2, 0, 2, 142 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 149 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 19, -57, 171 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 208 },
			["Morepower|nightslayer"] = { 20, 9, 56, 208 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 171 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 194 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 254 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 351 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 198 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 198 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 138 },
			["Deanski|nightslayer"] = { 2, 0, 5, 140 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 351 },
			["Hardx|nightslayer"] = { 2, 0, 2, 142 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 149 },
			["Yodead|nightslayer"] = { 1, 1, -18, 210 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 171 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 208 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 194 },
			["Morepower|nightslayer"] = { 20, 9, 56, 208 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 171 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 254 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 531 },
			["Tycat|nightslayer"] = { 15, 4, 10, 531 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 563 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 351 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 198 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 198 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 436 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 468 },
			["Yodead|nightslayer"] = { 3, 6, -43, 210 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 511 },
			["Cream|nightslayer"] = { 5, 0, 9, 395 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 544 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 395 },
			["Willinek|nightslayer"] = { 0, 5, -28, 564 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 711 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 470 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 138 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 501 },
			["Deanski|nightslayer"] = { 2, 0, 5, 140 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 351 },
			["Hardx|nightslayer"] = { 2, 0, 2, 142 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 149 },
			["Creationw|nightslayer"] = { 0, 1, -21, 711 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 171 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 208 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 194 },
			["Morepower|nightslayer"] = { 20, 9, 56, 208 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 171 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 254 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 531 },
			["Tycat|nightslayer"] = { 15, 4, 10, 531 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 563 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 351 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 198 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 198 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 436 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 468 },
			["Yodead|nightslayer"] = { 3, 6, -43, 210 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 511 },
			["Cream|nightslayer"] = { 5, 0, 9, 395 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 544 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 395 },
			["Willinek|nightslayer"] = { 0, 5, -28, 564 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 711 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 470 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 138 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 501 },
			["Deanski|nightslayer"] = { 2, 0, 5, 140 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 351 },
			["Hardx|nightslayer"] = { 2, 0, 2, 142 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 149 },
			["Creationw|nightslayer"] = { 0, 1, -21, 711 },
		},
	},
}

