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
	built = 1798023512,
	builtText = "2026-12-23 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 5, 3, 17, 99 },
			["Kipesh|nightslayer"] = { 4, 1, 17, 172 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 8, 10, 7, 172 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 99 },
			["Fanthom|nightslayer"] = { 9, 6, 44, 329 },
			["Redubbed|nightslayer"] = { 9, 6, 44, 329 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 279 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 279 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 279 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 279 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 296 },
			["Qantas|nightslayer"] = { 1, 0, 4, 279 },
			["Shigekazu|nightslayer"] = { 1, 0, 1, 303 },
			["Wílleh|nightslayer"] = { 1, 0, 1, 304 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 297 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 329 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 329 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 172 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 99 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 482 },
			["Tycat|nightslayer"] = { 12, 0, 48, 482 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 279 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 418 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 382 },
			["Rjp|nightslayer"] = { 7, 1, -18, 383 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 279 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 279 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 477 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 519 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 561 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 521 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 459 },
			["Oppose|nightslayer"] = { 2, 1, -5, 572 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 303 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 304 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 279 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 296 },
			["Qantas|nightslayer"] = { 1, 0, 4, 279 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 297 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 329 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 329 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 172 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 99 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 482 },
			["Tycat|nightslayer"] = { 12, 0, 48, 482 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 1285 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 279 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 418 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 382 },
			["Rjp|nightslayer"] = { 7, 1, -18, 383 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 279 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 279 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 477 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 519 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 561 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 521 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 459 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 1179 },
			["Oppose|nightslayer"] = { 2, 1, -5, 572 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 303 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 304 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 279 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 296 },
			["Qantas|nightslayer"] = { 1, 0, 4, 279 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 297 },
		},
	},
}

