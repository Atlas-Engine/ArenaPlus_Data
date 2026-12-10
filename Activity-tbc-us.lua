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
	built = 1796936313,
	builtText = "2026-12-10 03:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 0, 4, -50, 651 },
			["Execuite|nightslayer"] = { 2, 0, 12, 651 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 651 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 32, -78, 831 },
			["Couchman|dreamscythe"] = { 32, 29, 52, 868 },
			["Ryanin|dreamscythe"] = { 21, 20, -77, 854 },
			["Morepower|nightslayer"] = { 20, 9, 56, 868 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 831 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 914 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 1191 },
			["Tycat|nightslayer"] = { 15, 4, 10, 1191 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 1223 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 1011 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 858 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 858 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 1096 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 1128 },
			["Yodead|nightslayer"] = { 3, 6, -43, 870 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 1171 },
			["Cream|nightslayer"] = { 5, 0, 9, 1055 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 1204 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 1055 },
			["Willinek|nightslayer"] = { 0, 5, -28, 1224 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 651 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 1371 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 1130 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 798 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 1161 },
			["Deanski|nightslayer"] = { 2, 0, 5, 800 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 1011 },
			["Execuite|nightslayer"] = { 2, 0, 12, 651 },
			["Hardx|nightslayer"] = { 2, 0, 2, 802 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 651 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 809 },
			["Creationw|nightslayer"] = { 0, 1, -21, 1371 },
		},
	},
}

