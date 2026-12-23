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
	built = 1797998314,
	builtText = "2026-12-22 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 4, 4, 1, 39 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 57 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 39 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 39 },
			["Ryanin|dreamscythe"] = { 0, 1, -17, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 62 },
			["Tycat|nightslayer"] = { 12, 0, 48, 62 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 39 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 57 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 99 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 141 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 101 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 39 },
			["Oppose|nightslayer"] = { 2, 1, -5, 152 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 39 },
			["Ryanin|dreamscythe"] = { 0, 2, -23, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 62 },
			["Tycat|nightslayer"] = { 12, 0, 48, 62 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 39 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 57 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 99 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 141 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 101 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 39 },
			["Oppose|nightslayer"] = { 2, 1, -5, 152 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 39 },
			["Ryanin|dreamscythe"] = { 0, 2, -23, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 62 },
			["Tycat|nightslayer"] = { 12, 0, 48, 62 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 39 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 57 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 99 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 141 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 101 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 39 },
			["Oppose|nightslayer"] = { 2, 1, -5, 152 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 39 },
			["Ryanin|dreamscythe"] = { 0, 2, -23, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 1321 },
			["Druudix|nightslayer"] = { 9, 7, 23, 1353 },
			["Warex|nightslayer"] = { 9, 7, 23, 1355 },
			["Rjp|nightslayer"] = { 8, 6, -32, 1322 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 62 },
			["Macestunloto|nightslayer"] = { 7, 5, -34, 57 },
			["Tycat|nightslayer"] = { 12, 0, 48, 62 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 1343 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 1319 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 1351 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 865 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 1350 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 1319 },
			["Wzbx|dreamscythe"] = { 4, 5, -4, 39 },
			["Fanthom|nightslayer"] = { 4, 4, 1, 39 },
			["Redubbed|nightslayer"] = { 4, 4, 1, 39 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 1197 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 1200 },
			["Yodead|nightslayer"] = { 6, 1, 43, 1273 },
			["Blitzzkìn|nightslayer"] = { 2, 3, -24, 1436 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 99 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 1365 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 1364 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 1300 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 141 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 101 },
			["Gzlol|dreamscythe"] = { 2, 2, -1, 39 },
			["Morepower|nightslayer"] = { 4, 0, 33, 1273 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 759 },
			["Oppose|nightslayer"] = { 2, 1, -5, 152 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 1283 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 1281 },
			["Ryanin|dreamscythe"] = { 0, 2, -23, 39 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 1366 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 1366 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 1360 },
		},
	},
}

