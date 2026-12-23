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
	built = 1798016314,
	builtText = "2026-12-23 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 4, 1, 17, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 8, 10, 7, 52 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 159 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 159 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 159 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 159 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 176 },
			["Qantas|nightslayer"] = { 1, 0, 4, 159 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 177 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 209 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 209 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 52 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 159 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 262 },
			["Rjp|nightslayer"] = { 7, 1, -18, 264 },
			["Ryanin|dreamscythe"] = { 3, 5, -57, 298 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 159 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 159 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 357 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 339 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 183 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 184 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 159 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 176 },
			["Qantas|nightslayer"] = { 1, 0, 4, 159 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 177 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 209 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 209 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 52 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 362 },
			["Tycat|nightslayer"] = { 12, 0, 48, 362 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 159 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 298 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 262 },
			["Rjp|nightslayer"] = { 7, 1, -18, 264 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 159 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 159 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 357 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 399 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 441 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 401 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 339 },
			["Oppose|nightslayer"] = { 2, 1, -5, 452 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 183 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 184 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 159 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 176 },
			["Qantas|nightslayer"] = { 1, 0, 4, 159 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 177 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 209 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 209 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 52 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 362 },
			["Tycat|nightslayer"] = { 12, 0, 48, 362 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 1165 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 159 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 298 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 262 },
			["Rjp|nightslayer"] = { 7, 1, -18, 264 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 159 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 159 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 357 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 399 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 441 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 401 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 339 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 1059 },
			["Oppose|nightslayer"] = { 2, 1, -5, 452 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 183 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 184 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 159 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 176 },
			["Qantas|nightslayer"] = { 1, 0, 4, 159 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 177 },
		},
	},
}

