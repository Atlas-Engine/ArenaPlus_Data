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
	built = 1796918315,
	builtText = "2026-12-10 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 351 },
			["Execuite|nightslayer"] = { 2, 0, 12, 351 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 22, 19, -57, 531 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 568 },
			["Morepower|nightslayer"] = { 20, 9, 56, 568 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 531 },
			["Ryanin|dreamscythe"] = { 13, 15, -35, 554 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 614 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 711 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 558 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 558 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 351 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 498 },
			["Deanski|nightslayer"] = { 2, 0, 5, 500 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 711 },
			["Execuite|nightslayer"] = { 2, 0, 12, 351 },
			["Hardx|nightslayer"] = { 2, 0, 2, 502 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 351 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 509 },
			["Yodead|nightslayer"] = { 1, 1, -18, 570 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 531 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 568 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 554 },
			["Morepower|nightslayer"] = { 20, 9, 56, 568 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 531 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 614 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 891 },
			["Tycat|nightslayer"] = { 15, 4, 10, 891 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 923 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 711 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 558 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 558 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 796 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 828 },
			["Yodead|nightslayer"] = { 3, 6, -43, 570 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 871 },
			["Cream|nightslayer"] = { 5, 0, 9, 755 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 904 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 755 },
			["Willinek|nightslayer"] = { 0, 5, -28, 924 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 351 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 1071 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 830 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 498 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 861 },
			["Deanski|nightslayer"] = { 2, 0, 5, 500 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 711 },
			["Execuite|nightslayer"] = { 2, 0, 12, 351 },
			["Hardx|nightslayer"] = { 2, 0, 2, 502 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 351 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 509 },
			["Creationw|nightslayer"] = { 0, 1, -21, 1071 },
		},
	},
}

