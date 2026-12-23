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
	built = 1798005515,
	builtText = "2026-12-23 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 9, 6, 44, 29 },
			["Redubbed|nightslayer"] = { 9, 6, 44, 29 },
			["Peachnut|nightslayer"] = { 3, 7, -10, 14 },
			["Wílleh|nightslayer"] = { 1, 0, 1, 4 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 29 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 29 },
			["Peachnut|nightslayer"] = { 3, 7, -10, 14 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 82 },
			["Rjp|nightslayer"] = { 7, 1, -18, 84 },
			["Ryanin|dreamscythe"] = { 3, 5, -57, 118 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 177 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 159 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 4 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 118 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 29 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 29 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 182 },
			["Tycat|nightslayer"] = { 12, 0, 48, 182 },
			["Peachnut|nightslayer"] = { 3, 7, -10, 14 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 118 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 82 },
			["Rjp|nightslayer"] = { 7, 1, -18, 84 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 177 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 219 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 261 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 221 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 159 },
			["Oppose|nightslayer"] = { 2, 1, -5, 272 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 4 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 118 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 29 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 29 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 182 },
			["Tycat|nightslayer"] = { 12, 0, 48, 182 },
			["Peachnut|nightslayer"] = { 3, 7, -10, 14 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 118 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 82 },
			["Rjp|nightslayer"] = { 7, 1, -18, 84 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 177 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 219 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 261 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 221 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 159 },
			["Oppose|nightslayer"] = { 2, 1, -5, 272 },
			["Gzlol|dreamscythe"] = { 0, 2, -20, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 4 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 118 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 29 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 29 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 182 },
			["Tycat|nightslayer"] = { 12, 0, 48, 182 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 1439 },
			["Peachnut|nightslayer"] = { 3, 7, -10, 14 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 985 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 1439 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 118 },
			["Wzbx|dreamscythe"] = { 4, 5, -4, 159 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 82 },
			["Rjp|nightslayer"] = { 7, 1, -18, 84 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 1317 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 1320 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 177 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 219 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 1420 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 261 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 221 },
			["Gzlol|dreamscythe"] = { 2, 2, -1, 159 },
			["Morepower|nightslayer"] = { 4, 0, 33, 1393 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 879 },
			["Yodead|nightslayer"] = { 4, 0, 28, 1393 },
			["Oppose|nightslayer"] = { 2, 1, -5, 272 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 1403 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 1401 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 4 },
			["Shigekazu|nightslayer"] = { 1, 0, 4, 118 },
		},
	},
}

