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
	built = 1798009115,
	builtText = "2026-12-23 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 4, 9, -10, 39 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 39 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 39 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 39 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 39 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 56 },
			["Qantas|nightslayer"] = { 1, 0, 4, 39 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 9, 6, 44, 89 },
			["Redubbed|nightslayer"] = { 9, 6, 44, 89 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 39 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 142 },
			["Rjp|nightslayer"] = { 7, 1, -18, 144 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 39 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 39 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 39 },
			["Ryanin|dreamscythe"] = { 3, 4, -40, 178 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 63 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 64 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 39 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 56 },
			["Qantas|nightslayer"] = { 1, 0, 4, 39 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 57 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 89 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 89 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 39 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 242 },
			["Tycat|nightslayer"] = { 12, 0, 48, 242 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 39 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 178 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 142 },
			["Rjp|nightslayer"] = { 7, 1, -18, 144 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 39 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 237 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 279 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 321 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 281 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 219 },
			["Oppose|nightslayer"] = { 2, 1, -5, 332 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 63 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 64 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 39 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 56 },
			["Qantas|nightslayer"] = { 1, 0, 4, 39 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 57 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 89 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 89 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 39 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 242 },
			["Tycat|nightslayer"] = { 12, 0, 48, 242 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 39 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 178 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 142 },
			["Rjp|nightslayer"] = { 7, 1, -18, 144 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 39 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 237 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 279 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 321 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 281 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 219 },
			["Oppose|nightslayer"] = { 2, 1, -5, 332 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 63 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 64 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 39 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 56 },
			["Qantas|nightslayer"] = { 1, 0, 4, 39 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 57 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 89 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 89 },
			["Kipesh|nightslayer"] = { 4, 9, -10, 39 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 242 },
			["Tycat|nightslayer"] = { 12, 0, 48, 242 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 1045 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 39 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 178 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 142 },
			["Rjp|nightslayer"] = { 7, 1, -18, 144 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 1377 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 39 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 1380 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 39 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 237 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 279 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 321 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 281 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 219 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 939 },
			["Oppose|nightslayer"] = { 2, 1, -5, 332 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 63 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 64 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 39 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 56 },
			["Qantas|nightslayer"] = { 1, 0, 4, 39 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 57 },
		},
	},
}

