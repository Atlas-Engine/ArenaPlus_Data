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
	built = 1796921914,
	builtText = "2026-12-10 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 628 },
			["Gzlol|dreamscythe"] = { 6, 11, -74, 591 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 591 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 614 },
			["Morepower|nightslayer"] = { 13, 1, 48, 628 },
			["Xpectdeath|nightslayer"] = { 12, 0, 54, 674 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 618 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 618 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 411 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 558 },
			["Deanski|nightslayer"] = { 2, 0, 5, 560 },
			["Execuite|nightslayer"] = { 2, 0, 12, 411 },
			["Hardx|nightslayer"] = { 2, 0, 2, 562 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 411 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 569 },
			["Yodead|nightslayer"] = { 1, 1, -18, 630 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 591 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 628 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 614 },
			["Morepower|nightslayer"] = { 20, 9, 56, 628 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 591 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 674 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 951 },
			["Tycat|nightslayer"] = { 15, 4, 10, 951 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 983 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 771 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 618 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 618 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 856 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 888 },
			["Yodead|nightslayer"] = { 3, 6, -43, 630 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 931 },
			["Cream|nightslayer"] = { 5, 0, 9, 815 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 964 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 815 },
			["Willinek|nightslayer"] = { 0, 5, -28, 984 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 411 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 1131 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 890 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 558 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 921 },
			["Deanski|nightslayer"] = { 2, 0, 5, 560 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 771 },
			["Execuite|nightslayer"] = { 2, 0, 12, 411 },
			["Hardx|nightslayer"] = { 2, 0, 2, 562 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 411 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 569 },
			["Creationw|nightslayer"] = { 0, 1, -21, 1131 },
		},
	},
}

