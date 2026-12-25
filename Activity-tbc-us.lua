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
	built = 1798160311,
	builtText = "2026-12-24 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 39 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 39 },
			["Swåcked|nightslayer"] = { 4, 0, 19, 39 },
			["Vcufratlead|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 39 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 39 },
			["Swåcked|nightslayer"] = { 4, 0, 19, 39 },
			["Vcufratlead|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 39 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 39 },
			["Swåcked|nightslayer"] = { 4, 0, 19, 39 },
			["Vcufratlead|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 4, 17, 39 },
			["Möxie|dreamscythe"] = { 8, 4, 33, 39 },
			["Swåcked|nightslayer"] = { 4, 0, 19, 39 },
			["Vcufratlead|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 30, 25, -5, 39 },
			["Möxie|dreamscythe"] = { 28, 24, 107, 39 },
			["Morepower|nightslayer"] = { 28, 22, -88, 1065 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 1153 },
			["Triylz|nightslayer"] = { 23, 11, 35, 1153 },
			["Yodead|nightslayer"] = { 18, 12, -71, 1061 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 1143 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 1142 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 1202 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 904 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 972 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 1032 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 1207 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 1175 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 878 },
			["Albophd|nightslayer"] = { 8, 6, -23, 1097 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 1097 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 1223 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 1223 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 1045 },
			["Arpx|nightslayer"] = { 6, 3, -45, 1104 },
			["Rjp|nightslayer"] = { 9, 0, 67, 1033 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 998 },
			["Swåcked|nightslayer"] = { 4, 0, 19, 39 },
			["Vcufratlead|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
}

