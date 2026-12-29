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
	built = 1798567111,
	builtText = "2026-12-29 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blueskies|dreamscythe"] = { 1, 1, 9, 339 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 481 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 480 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 667 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 662 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 519 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 489 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 489 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 519 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 568 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 668 },
			["Triyl|nightslayer"] = { 11, 6, 17, 519 },
			["Boombear|nightslayer"] = { 9, 4, 0, 589 },
			["Twangy|nightslayer"] = { 9, 4, 0, 604 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 699 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 656 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 654 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 699 },
			["Illness|nightslayer"] = { 3, 0, 22, 699 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 699 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 339 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 519 },
			["Qantas|nightslayer"] = { 2, 0, 22, 550 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 582 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 582 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 339 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 481 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 480 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 667 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 662 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 519 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 489 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 489 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 519 },
			["Oppose|nightslayer"] = { 13, 7, 51, 733 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 568 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 668 },
			["Triyl|nightslayer"] = { 11, 6, 17, 519 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 787 },
			["Yodead|nightslayer"] = { 10, 4, 75, 788 },
			["Boombear|nightslayer"] = { 9, 4, 0, 589 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 816 },
			["Triylz|nightslayer"] = { 7, 6, -13, 817 },
			["Twangy|nightslayer"] = { 9, 4, 0, 604 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 656 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 654 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 857 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 770 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 879 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 699 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 723 },
			["Ynform|nightslayer"] = { 4, 5, -15, 723 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 846 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 850 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 927 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 926 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 745 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 699 },
			["Illness|nightslayer"] = { 3, 0, 22, 699 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 699 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 339 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 519 },
			["Qantas|nightslayer"] = { 2, 0, 22, 550 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 582 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 879 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 582 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 339 },
		},
	},
}

