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
	built = 1798001913,
	builtText = "2026-12-22 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 7, 1, -21, 22 },
			["Rjp|nightslayer"] = { 7, 1, -18, 24 },
			["Ryanin|dreamscythe"] = { 3, 4, -40, 58 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 58 },
			["Wílleh|nightslayer"] = { 1, 0, 4, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 122 },
			["Tycat|nightslayer"] = { 12, 0, 48, 122 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 99 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 22 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 99 },
			["Rjp|nightslayer"] = { 7, 1, -18, 24 },
			["Ryanin|dreamscythe"] = { 3, 5, -57, 58 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 117 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 159 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 161 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 99 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 99 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 58 },
			["Wílleh|nightslayer"] = { 1, 0, 4, 58 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 122 },
			["Tycat|nightslayer"] = { 12, 0, 48, 122 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 58 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 99 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 22 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 99 },
			["Rjp|nightslayer"] = { 7, 1, -18, 24 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 117 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 159 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 201 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 161 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 99 },
			["Oppose|nightslayer"] = { 2, 1, -5, 212 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 99 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 58 },
			["Wílleh|nightslayer"] = { 1, 0, 4, 58 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 122 },
			["Tycat|nightslayer"] = { 12, 0, 48, 122 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 58 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 99 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 22 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 99 },
			["Rjp|nightslayer"] = { 7, 1, -18, 24 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 117 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 159 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 201 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 161 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 99 },
			["Oppose|nightslayer"] = { 2, 1, -5, 212 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 99 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 58 },
			["Wílleh|nightslayer"] = { 1, 0, 4, 58 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 17, 8, -80, 22 },
			["Rjp|nightslayer"] = { 15, 7, -50, 24 },
			["Druudix|nightslayer"] = { 9, 7, 23, 1413 },
			["Warex|nightslayer"] = { 9, 7, 23, 1415 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 122 },
			["Tycat|nightslayer"] = { 12, 0, 48, 122 },
			["Shigekazu|nightslayer"] = { 4, 7, -74, 58 },
			["Wílleh|nightslayer"] = { 4, 7, -74, 58 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 1403 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 1379 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 925 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 1379 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 58 },
			["Wzbx|dreamscythe"] = { 4, 5, -4, 99 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 99 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 99 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 1257 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 1260 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 117 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 159 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 1425 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 1424 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 1360 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 201 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 161 },
			["Gzlol|dreamscythe"] = { 2, 2, -1, 99 },
			["Morepower|nightslayer"] = { 4, 0, 33, 1333 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 819 },
			["Yodead|nightslayer"] = { 4, 0, 28, 1333 },
			["Oppose|nightslayer"] = { 2, 1, -5, 212 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 1343 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 1341 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 1426 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 1426 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 1420 },
		},
	},
}

