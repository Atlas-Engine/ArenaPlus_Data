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
	built = 1796914713,
	builtText = "2026-12-10 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 291 },
			["Execuite|nightslayer"] = { 2, 0, 12, 291 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 291 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 19, -57, 471 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 508 },
			["Morepower|nightslayer"] = { 20, 9, 56, 508 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 471 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 494 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 554 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 651 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 498 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 498 },
			["Cream|nightslayer"] = { 5, 0, 9, 695 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 695 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 291 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 438 },
			["Deanski|nightslayer"] = { 2, 0, 5, 440 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 651 },
			["Execuite|nightslayer"] = { 2, 0, 12, 291 },
			["Hardx|nightslayer"] = { 2, 0, 2, 442 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 291 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 449 },
			["Yodead|nightslayer"] = { 1, 1, -18, 510 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 471 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 508 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 494 },
			["Morepower|nightslayer"] = { 20, 9, 56, 508 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 471 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 554 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 831 },
			["Tycat|nightslayer"] = { 15, 4, 10, 831 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 863 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 651 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 498 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 498 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 736 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 768 },
			["Yodead|nightslayer"] = { 3, 6, -43, 510 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 811 },
			["Cream|nightslayer"] = { 5, 0, 9, 695 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 844 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 695 },
			["Willinek|nightslayer"] = { 0, 5, -28, 864 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 291 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 1011 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 770 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 438 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 801 },
			["Deanski|nightslayer"] = { 2, 0, 5, 440 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 651 },
			["Execuite|nightslayer"] = { 2, 0, 12, 291 },
			["Hardx|nightslayer"] = { 2, 0, 2, 442 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 291 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 449 },
			["Creationw|nightslayer"] = { 0, 1, -21, 1011 },
		},
	},
}

