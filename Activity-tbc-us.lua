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
	built = 1798027113,
	builtText = "2026-12-23 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 5, 3, 17, 159 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 8, 10, 7, 232 },
			["Peachnut|nightslayer"] = { 5, 3, 17, 159 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 339 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 339 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 339 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 339 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 356 },
			["Qantas|nightslayer"] = { 1, 0, 4, 339 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 357 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 389 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 389 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 232 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 159 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 542 },
			["Tycat|nightslayer"] = { 12, 0, 48, 542 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 339 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 478 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 442 },
			["Rjp|nightslayer"] = { 7, 1, -18, 444 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 339 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 339 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 537 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 579 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 621 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 581 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 519 },
			["Oppose|nightslayer"] = { 2, 1, -5, 632 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 363 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 364 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 339 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 356 },
			["Qantas|nightslayer"] = { 1, 0, 4, 339 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 357 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 389 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 389 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 232 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 159 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 542 },
			["Tycat|nightslayer"] = { 12, 0, 48, 542 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 1345 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 339 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 478 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 442 },
			["Rjp|nightslayer"] = { 7, 1, -18, 444 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 339 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 339 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 537 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 579 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 621 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 581 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 519 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 1239 },
			["Oppose|nightslayer"] = { 2, 1, -5, 632 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 363 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 364 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 339 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 356 },
			["Qantas|nightslayer"] = { 1, 0, 4, 339 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 357 },
		},
	},
}

