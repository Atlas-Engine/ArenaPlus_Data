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
	built = 1796903914,
	builtText = "2026-12-10 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 111 },
			["Execuite|nightslayer"] = { 2, 0, 12, 111 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 328 },
			["Gzlol|dreamscythe"] = { 6, 11, -74, 291 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 291 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 314 },
			["Morepower|nightslayer"] = { 13, 1, 48, 328 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 318 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 318 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 111 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 258 },
			["Deanski|nightslayer"] = { 2, 0, 5, 260 },
			["Execuite|nightslayer"] = { 2, 0, 12, 111 },
			["Hardx|nightslayer"] = { 2, 0, 2, 262 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 111 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 269 },
			["Yodead|nightslayer"] = { 1, 1, -18, 330 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 291 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 328 },
			["Ryanin|dreamscythe"] = { 18, 20, -86, 314 },
			["Morepower|nightslayer"] = { 20, 9, 56, 328 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 291 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 374 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 651 },
			["Tycat|nightslayer"] = { 15, 4, 10, 651 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 471 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 318 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 318 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 556 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 588 },
			["Yodead|nightslayer"] = { 3, 6, -43, 330 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 631 },
			["Cream|nightslayer"] = { 5, 0, 9, 515 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 664 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 515 },
			["Willinek|nightslayer"] = { 0, 5, -28, 684 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 111 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 590 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 258 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 621 },
			["Deanski|nightslayer"] = { 2, 0, 5, 260 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 471 },
			["Execuite|nightslayer"] = { 2, 0, 12, 111 },
			["Hardx|nightslayer"] = { 2, 0, 2, 262 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 111 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 683 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 269 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 291 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 328 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 314 },
			["Morepower|nightslayer"] = { 20, 9, 56, 328 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 291 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 374 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 651 },
			["Tycat|nightslayer"] = { 15, 4, 10, 651 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 683 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 471 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 318 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 318 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 556 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 588 },
			["Yodead|nightslayer"] = { 3, 6, -43, 330 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 631 },
			["Cream|nightslayer"] = { 5, 0, 9, 515 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 664 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 515 },
			["Willinek|nightslayer"] = { 0, 5, -28, 684 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 111 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 831 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 590 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 258 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 621 },
			["Deanski|nightslayer"] = { 2, 0, 5, 260 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 471 },
			["Execuite|nightslayer"] = { 2, 0, 12, 111 },
			["Hardx|nightslayer"] = { 2, 0, 2, 262 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 111 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 269 },
			["Creationw|nightslayer"] = { 0, 1, -21, 831 },
		},
	},
}

