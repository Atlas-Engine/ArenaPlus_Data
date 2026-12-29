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
	built = 1798559913,
	builtText = "2026-12-29 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 4, 3, 22, 360 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 219 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 219 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 361 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 360 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 547 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 542 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 399 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 369 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 369 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 399 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 448 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 548 },
			["Triyl|nightslayer"] = { 11, 6, 17, 399 },
			["Boombear|nightslayer"] = { 9, 4, 0, 469 },
			["Oppose|nightslayer"] = { 7, 6, 21, 613 },
			["Palapapa|nightslayer"] = { 9, 4, 25, 667 },
			["Twangy|nightslayer"] = { 9, 4, 0, 484 },
			["Yodead|nightslayer"] = { 9, 4, 61, 668 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 650 },
			["Doobmaxtwo|nightslayer"] = { 4, 6, -40, 696 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 579 },
			["Triylz|nightslayer"] = { 4, 6, -41, 697 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 603 },
			["Ynform|nightslayer"] = { 4, 5, -15, 603 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 536 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 534 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 625 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 579 },
			["Illness|nightslayer"] = { 3, 0, 22, 579 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 579 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 219 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 399 },
			["Qantas|nightslayer"] = { 2, 0, 22, 430 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 462 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 462 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 219 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 361 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 360 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 547 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 542 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 399 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 369 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 369 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 399 },
			["Oppose|nightslayer"] = { 13, 7, 51, 613 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 448 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 548 },
			["Triyl|nightslayer"] = { 11, 6, 17, 399 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 667 },
			["Yodead|nightslayer"] = { 10, 4, 75, 668 },
			["Boombear|nightslayer"] = { 9, 4, 0, 469 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 696 },
			["Triylz|nightslayer"] = { 7, 6, -13, 697 },
			["Twangy|nightslayer"] = { 9, 4, 0, 484 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 536 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 534 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 737 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 650 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 759 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 579 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 603 },
			["Ynform|nightslayer"] = { 4, 5, -15, 603 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 726 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 730 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 807 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 806 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 1438 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 625 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 579 },
			["Illness|nightslayer"] = { 3, 0, 22, 579 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 579 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 219 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 399 },
			["Qantas|nightslayer"] = { 2, 0, 22, 430 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 462 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 759 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 462 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 219 },
		},
	},
}

