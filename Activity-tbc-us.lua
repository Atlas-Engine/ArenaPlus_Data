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
	built = 1798012716,
	builtText = "2026-12-23 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 9, 6, 44, 149 },
			["Redubbed|nightslayer"] = { 9, 6, 44, 149 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 99 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 99 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 99 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 99 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 99 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 116 },
			["Qantas|nightslayer"] = { 1, 0, 4, 99 },
			["Shigekazu|nightslayer"] = { 1, 0, 1, 123 },
			["Wílleh|nightslayer"] = { 1, 0, 1, 124 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 117 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 149 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 149 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 99 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 302 },
			["Tycat|nightslayer"] = { 12, 0, 48, 302 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 99 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 203 },
			["Rjp|nightslayer"] = { 7, 1, -18, 204 },
			["Ryanin|dreamscythe"] = { 3, 5, -57, 238 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 99 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 99 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 297 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 339 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 341 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 279 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 123 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 124 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 99 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 116 },
			["Qantas|nightslayer"] = { 1, 0, 4, 99 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 117 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 149 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 149 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 99 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 302 },
			["Tycat|nightslayer"] = { 12, 0, 48, 302 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 99 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 238 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 203 },
			["Rjp|nightslayer"] = { 7, 1, -18, 204 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 99 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 99 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 297 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 339 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 381 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 341 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 279 },
			["Oppose|nightslayer"] = { 2, 1, -5, 392 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 123 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 124 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 99 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 116 },
			["Qantas|nightslayer"] = { 1, 0, 4, 99 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 117 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 149 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 149 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 99 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 302 },
			["Tycat|nightslayer"] = { 12, 0, 48, 302 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 1105 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 99 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 238 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 203 },
			["Rjp|nightslayer"] = { 7, 1, -18, 204 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 1437 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 99 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 99 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 297 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 339 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 381 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 341 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 279 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 999 },
			["Oppose|nightslayer"] = { 2, 1, -5, 392 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 123 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 124 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 99 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 116 },
			["Qantas|nightslayer"] = { 1, 0, 4, 99 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 117 },
		},
	},
}

