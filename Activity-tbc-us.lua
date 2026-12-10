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
	built = 1796900315,
	builtText = "2026-12-10 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 51 },
			["Execuite|nightslayer"] = { 2, 0, 12, 51 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 51 },
			["Execuite|nightslayer"] = { 2, 0, 12, 51 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 268 },
			["Gzlol|dreamscythe"] = { 6, 11, -74, 231 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 231 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 254 },
			["Morepower|nightslayer"] = { 13, 1, 48, 268 },
			["Xpectdeath|nightslayer"] = { 12, 0, 54, 314 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 258 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 258 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 51 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 198 },
			["Deanski|nightslayer"] = { 2, 0, 5, 200 },
			["Execuite|nightslayer"] = { 2, 0, 12, 51 },
			["Hardx|nightslayer"] = { 2, 0, 2, 202 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 51 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 209 },
			["Yodead|nightslayer"] = { 1, 1, -18, 270 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 231 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 268 },
			["Ryanin|dreamscythe"] = { 18, 20, -86, 254 },
			["Morepower|nightslayer"] = { 20, 9, 56, 268 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 231 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 314 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 591 },
			["Tycat|nightslayer"] = { 15, 4, 10, 591 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 411 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 258 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 258 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 496 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 528 },
			["Yodead|nightslayer"] = { 3, 6, -43, 270 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 571 },
			["Cream|nightslayer"] = { 5, 0, 9, 455 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 604 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 455 },
			["Willinek|nightslayer"] = { 0, 5, -28, 624 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 51 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 530 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 198 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 561 },
			["Deanski|nightslayer"] = { 2, 0, 5, 200 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 411 },
			["Execuite|nightslayer"] = { 2, 0, 12, 51 },
			["Hardx|nightslayer"] = { 2, 0, 2, 202 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 51 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 623 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 209 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 231 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 268 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 254 },
			["Morepower|nightslayer"] = { 20, 9, 56, 268 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 231 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 314 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 591 },
			["Tycat|nightslayer"] = { 15, 4, 10, 591 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 623 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 411 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 258 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 258 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 496 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 528 },
			["Yodead|nightslayer"] = { 3, 6, -43, 270 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 571 },
			["Cream|nightslayer"] = { 5, 0, 9, 455 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 604 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 455 },
			["Willinek|nightslayer"] = { 0, 5, -28, 624 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 51 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 771 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 530 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 198 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 561 },
			["Deanski|nightslayer"] = { 2, 0, 5, 200 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 411 },
			["Execuite|nightslayer"] = { 2, 0, 12, 51 },
			["Hardx|nightslayer"] = { 2, 0, 2, 202 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 51 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 209 },
			["Creationw|nightslayer"] = { 0, 1, -21, 771 },
		},
	},
}

