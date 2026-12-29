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
	built = 1798556312,
	builtText = "2026-12-29 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Blueskies|dreamscythe"] = { 1, 1, 9, 159 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 159 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 301 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 300 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 339 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 339 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 309 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 309 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 159 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 339 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 159 },
			["Triyl|nightslayer"] = { 0, 1, -14, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 301 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 300 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 487 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 482 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 339 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 309 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 309 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 339 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 388 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 488 },
			["Triyl|nightslayer"] = { 11, 6, 17, 339 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 607 },
			["Yodead|nightslayer"] = { 10, 4, 75, 608 },
			["Boombear|nightslayer"] = { 9, 4, 0, 409 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 636 },
			["Oppose|nightslayer"] = { 7, 6, 21, 553 },
			["Triylz|nightslayer"] = { 7, 6, -13, 637 },
			["Twangy|nightslayer"] = { 9, 4, 0, 424 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 476 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 474 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 677 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 590 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 699 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 519 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 543 },
			["Ynform|nightslayer"] = { 4, 5, -15, 543 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 666 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 670 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 565 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 519 },
			["Illness|nightslayer"] = { 3, 0, 22, 519 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 519 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 159 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 339 },
			["Qantas|nightslayer"] = { 2, 0, 22, 370 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 402 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 699 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 402 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 159 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 301 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 300 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 487 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 482 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 339 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 309 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 309 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 339 },
			["Oppose|nightslayer"] = { 13, 7, 51, 553 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 388 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 488 },
			["Triyl|nightslayer"] = { 11, 6, 17, 339 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 607 },
			["Yodead|nightslayer"] = { 10, 4, 75, 608 },
			["Boombear|nightslayer"] = { 9, 4, 0, 409 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 636 },
			["Triylz|nightslayer"] = { 7, 6, -13, 637 },
			["Twangy|nightslayer"] = { 9, 4, 0, 424 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 476 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 474 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 677 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 590 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 699 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 519 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 543 },
			["Ynform|nightslayer"] = { 4, 5, -15, 543 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 666 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 670 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 747 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 746 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 1378 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 565 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 519 },
			["Illness|nightslayer"] = { 3, 0, 22, 519 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 519 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 159 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 339 },
			["Qantas|nightslayer"] = { 2, 0, 22, 370 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 402 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 699 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 402 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 159 },
		},
	},
}

