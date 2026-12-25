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
	built = 1798171113,
	builtText = "2026-12-24 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 0, 1, -4, 39 },
			["Möxie|dreamscythe"] = { 0, 1, -3, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 0, 1, -4, 39 },
			["Möxie|dreamscythe"] = { 0, 1, -3, 52 },
			["Swåcked|nightslayer"] = { 1, 0, 5, 71 },
			["Vcufratlead|nightslayer"] = { 1, 0, 2, 71 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 5, 13, 39 },
			["Möxie|dreamscythe"] = { 8, 5, 30, 52 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 71 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 71 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 5, 13, 39 },
			["Möxie|dreamscythe"] = { 8, 5, 30, 52 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 71 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 71 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 28, 25, 104, 52 },
			["Gzlol|dreamscythe"] = { 26, 24, -31, 39 },
			["Morepower|nightslayer"] = { 18, 16, -71, 1245 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 1333 },
			["Triylz|nightslayer"] = { 17, 8, 30, 1333 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 1323 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 1322 },
			["Yodead|nightslayer"] = { 11, 9, -73, 1241 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 1084 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 1152 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 1212 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 1387 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 1355 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 1058 },
			["Albophd|nightslayer"] = { 8, 6, -23, 1277 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 1277 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 1403 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 1403 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 1225 },
			["Xpectdeath|nightslayer"] = { 5, 6, -38, 1382 },
			["Arpx|nightslayer"] = { 6, 3, -45, 1284 },
			["Rjp|nightslayer"] = { 9, 0, 67, 1213 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 1178 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 71 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 71 },
		},
	},
}

