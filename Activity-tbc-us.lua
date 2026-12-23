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
	built = 1797994713,
	builtText = "2026-12-22 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 2 },
			["Tycat|nightslayer"] = { 12, 0, 48, 2 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 39 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 2 },
			["Tycat|nightslayer"] = { 12, 0, 48, 2 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 39 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 81 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 41 },
			["Oppose|nightslayer"] = { 2, 1, -5, 92 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 114 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 2 },
			["Tycat|nightslayer"] = { 12, 0, 48, 2 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 39 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 81 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 41 },
			["Oppose|nightslayer"] = { 2, 1, -5, 92 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 114 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 12, 0, 48, 2 },
			["Tycat|nightslayer"] = { 12, 0, 48, 2 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 39 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 81 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 41 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 699 },
			["Oppose|nightslayer"] = { 2, 1, -5, 92 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 114 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 1240 },
			["Druudix|nightslayer"] = { 13, 8, 46, 1293 },
			["Warex|nightslayer"] = { 13, 8, 46, 1295 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 1395 },
			["Nlory|nightslayer"] = { 6, 11, 46, 1396 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 1261 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 1382 },
			["Triylz|nightslayer"] = { 12, 4, 47, 1381 },
			["Oppose|nightslayer"] = { 8, 7, -7, 92 },
			["Ryybo|dreamscythe"] = { 6, 9, -85, 81 },
			["Rjp|nightslayer"] = { 8, 6, -32, 1262 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 2 },
			["Tycat|nightslayer"] = { 12, 0, 48, 2 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 1376 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 1283 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 1420 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 1375 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 1259 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 1420 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 1291 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 805 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 1290 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 1259 },
			["Zofì|nightslayer"] = { 8, 2, 59, 1420 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 1380 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 1240 },
			["Cakæter|dreamscythe"] = { 7, 1, 30, 1137 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 1140 },
			["Siusi|nightslayer"] = { 5, 2, 33, 1420 },
			["Yodead|nightslayer"] = { 6, 1, 43, 1213 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 39 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 1305 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 1304 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 1240 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 41 },
			["Morepower|nightslayer"] = { 4, 0, 33, 1213 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 699 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 1223 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 1221 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 114 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 1306 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 1306 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 1300 },
		},
	},
}

