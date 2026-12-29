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
	built = 1798574312,
	builtText = "2026-12-29 02:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 601 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 600 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 639 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 639 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 609 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 609 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 688 },
			["Boombear|nightslayer"] = { 6, 4, -14, 709 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 459 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 639 },
			["Qantas|nightslayer"] = { 2, 0, 22, 670 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 702 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 702 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 459 },
			["Triyl|nightslayer"] = { 0, 1, -14, 639 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 601 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 600 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 787 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 782 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 639 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 609 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 609 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 639 },
			["Oppose|nightslayer"] = { 13, 7, 51, 853 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 688 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 788 },
			["Triyl|nightslayer"] = { 11, 6, 17, 639 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 907 },
			["Yodead|nightslayer"] = { 10, 4, 75, 908 },
			["Boombear|nightslayer"] = { 9, 4, 0, 709 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 936 },
			["Triylz|nightslayer"] = { 7, 6, -13, 937 },
			["Twangy|nightslayer"] = { 9, 4, 0, 724 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 776 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 774 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 977 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 890 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 999 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 819 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 843 },
			["Ynform|nightslayer"] = { 4, 5, -15, 843 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 966 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 970 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 1047 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 1046 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 865 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 819 },
			["Illness|nightslayer"] = { 3, 0, 22, 819 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 819 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 459 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 639 },
			["Qantas|nightslayer"] = { 2, 0, 22, 670 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 702 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 999 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 702 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 459 },
		},
	},
}

