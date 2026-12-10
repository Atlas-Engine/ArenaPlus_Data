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
	built = 1796925513,
	builtText = "2026-12-10 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 7, 10, -28, 688 },
			["Gzlol|dreamscythe"] = { 6, 11, -74, 651 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 651 },
			["Ryanin|dreamscythe"] = { 9, 8, 2, 674 },
			["Morepower|nightslayer"] = { 13, 1, 48, 688 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 678 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 678 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 471 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 618 },
			["Deanski|nightslayer"] = { 2, 0, 5, 620 },
			["Execuite|nightslayer"] = { 2, 0, 12, 471 },
			["Hardx|nightslayer"] = { 2, 0, 2, 622 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 471 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 629 },
			["Yodead|nightslayer"] = { 1, 1, -18, 690 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 651 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 688 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 674 },
			["Morepower|nightslayer"] = { 20, 9, 56, 688 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 651 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 734 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 1011 },
			["Tycat|nightslayer"] = { 15, 4, 10, 1011 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 1043 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 831 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 678 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 678 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 916 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 948 },
			["Yodead|nightslayer"] = { 3, 6, -43, 690 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 991 },
			["Cream|nightslayer"] = { 5, 0, 9, 875 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 1024 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 875 },
			["Willinek|nightslayer"] = { 0, 5, -28, 1044 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 471 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 1191 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 950 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 618 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 981 },
			["Deanski|nightslayer"] = { 2, 0, 5, 620 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 831 },
			["Execuite|nightslayer"] = { 2, 0, 12, 471 },
			["Hardx|nightslayer"] = { 2, 0, 2, 622 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 471 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 629 },
			["Creationw|nightslayer"] = { 0, 1, -21, 1191 },
		},
	},
}

