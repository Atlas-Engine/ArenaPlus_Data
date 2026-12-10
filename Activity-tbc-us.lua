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
	built = 1796929116,
	builtText = "2026-12-10 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 6, 11, -74, 711 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 711 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 531 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 678 },
			["Deanski|nightslayer"] = { 2, 0, 5, 680 },
			["Execuite|nightslayer"] = { 2, 0, 12, 531 },
			["Hardx|nightslayer"] = { 2, 0, 2, 682 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 531 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 689 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 711 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 748 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 734 },
			["Morepower|nightslayer"] = { 20, 9, 56, 748 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 711 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 794 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 1071 },
			["Tycat|nightslayer"] = { 15, 4, 10, 1071 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 1103 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 891 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 738 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 738 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 976 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 1008 },
			["Yodead|nightslayer"] = { 3, 6, -43, 750 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 1051 },
			["Cream|nightslayer"] = { 5, 0, 9, 935 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 1084 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 935 },
			["Willinek|nightslayer"] = { 0, 5, -28, 1104 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 531 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 1251 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 1010 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 678 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 1041 },
			["Deanski|nightslayer"] = { 2, 0, 5, 680 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 891 },
			["Execuite|nightslayer"] = { 2, 0, 12, 531 },
			["Hardx|nightslayer"] = { 2, 0, 2, 682 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 531 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 689 },
			["Creationw|nightslayer"] = { 0, 1, -21, 1251 },
		},
	},
}

