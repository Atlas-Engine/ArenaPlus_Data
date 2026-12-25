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
	built = 1798167513,
	builtText = "2026-12-24 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Swåcked|nightslayer"] = { 1, 0, 5, 11 },
			["Vcufratlead|nightslayer"] = { 1, 0, 2, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 159 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 159 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 11 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 159 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 159 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 11 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 11 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 159 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 159 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 11 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 11 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 30, 25, -5, 159 },
			["Möxie|dreamscythe"] = { 28, 24, 107, 159 },
			["Morepower|nightslayer"] = { 28, 22, -88, 1185 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 1273 },
			["Triylz|nightslayer"] = { 23, 11, 35, 1273 },
			["Yodead|nightslayer"] = { 14, 12, -96, 1181 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 1263 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 1262 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 1024 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 1092 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 1152 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 1327 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 1295 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 998 },
			["Albophd|nightslayer"] = { 8, 6, -23, 1217 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 1217 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 1343 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 1343 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 1165 },
			["Xpectdeath|nightslayer"] = { 5, 7, -48, 1322 },
			["Arpx|nightslayer"] = { 6, 3, -45, 1224 },
			["Rjp|nightslayer"] = { 9, 0, 67, 1153 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 1118 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 11 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 11 },
		},
	},
}

