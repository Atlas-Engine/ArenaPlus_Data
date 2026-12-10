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
	built = 1796911113,
	builtText = "2026-12-10 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 231 },
			["Execuite|nightslayer"] = { 2, 0, 12, 231 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 231 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 19, -57, 411 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 448 },
			["Morepower|nightslayer"] = { 20, 9, 56, 448 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 411 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 434 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 494 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 591 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 438 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 438 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 676 },
			["Yodead|nightslayer"] = { 3, 6, -43, 450 },
			["Cream|nightslayer"] = { 5, 0, 9, 635 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 635 },
			["Ferolp|nightslayer"] = { 4, 0, 70, 708 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 231 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 710 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 378 },
			["Deanski|nightslayer"] = { 2, 0, 5, 380 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 591 },
			["Execuite|nightslayer"] = { 2, 0, 12, 231 },
			["Hardx|nightslayer"] = { 2, 0, 2, 382 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 231 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 389 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 411 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 448 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 434 },
			["Morepower|nightslayer"] = { 20, 9, 56, 448 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 411 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 494 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 771 },
			["Tycat|nightslayer"] = { 15, 4, 10, 771 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 803 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 591 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 438 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 438 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 676 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 708 },
			["Yodead|nightslayer"] = { 3, 6, -43, 450 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 751 },
			["Cream|nightslayer"] = { 5, 0, 9, 635 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 784 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 635 },
			["Willinek|nightslayer"] = { 0, 5, -28, 804 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 231 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 951 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 710 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 378 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 741 },
			["Deanski|nightslayer"] = { 2, 0, 5, 380 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 591 },
			["Execuite|nightslayer"] = { 2, 0, 12, 231 },
			["Hardx|nightslayer"] = { 2, 0, 2, 382 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 231 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 389 },
			["Creationw|nightslayer"] = { 0, 1, -21, 951 },
		},
	},
}

