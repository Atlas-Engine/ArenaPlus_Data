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
	built = 1798570711,
	builtText = "2026-12-29 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 541 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 540 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 579 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 579 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 549 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 549 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 628 },
			["Boombear|nightslayer"] = { 6, 4, -14, 649 },
			["Twangy|nightslayer"] = { 6, 4, -14, 664 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 716 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 714 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 399 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 579 },
			["Qantas|nightslayer"] = { 2, 0, 22, 610 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 642 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 642 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 399 },
			["Triyl|nightslayer"] = { 0, 1, -14, 579 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 541 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 540 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 727 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 722 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 579 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 549 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 549 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 579 },
			["Oppose|nightslayer"] = { 13, 7, 51, 793 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 628 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 728 },
			["Triyl|nightslayer"] = { 11, 6, 17, 579 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 847 },
			["Yodead|nightslayer"] = { 10, 4, 75, 848 },
			["Boombear|nightslayer"] = { 9, 4, 0, 649 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 876 },
			["Triylz|nightslayer"] = { 7, 6, -13, 877 },
			["Twangy|nightslayer"] = { 9, 4, 0, 664 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 716 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 714 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 917 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 830 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 939 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 759 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 783 },
			["Ynform|nightslayer"] = { 4, 5, -15, 783 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 906 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 910 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 987 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 986 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 805 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 759 },
			["Illness|nightslayer"] = { 3, 0, 22, 759 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 759 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 399 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 579 },
			["Qantas|nightslayer"] = { 2, 0, 22, 610 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 642 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 939 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 642 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 399 },
		},
	},
}

