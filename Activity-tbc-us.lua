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
	built = 1798577913,
	builtText = "2026-12-29 03:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 661 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 660 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 699 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 699 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 669 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 669 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 519 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 699 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 519 },
			["Triyl|nightslayer"] = { 0, 1, -14, 699 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 661 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 660 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 847 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 842 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 699 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 669 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 669 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 699 },
			["Oppose|nightslayer"] = { 13, 7, 51, 913 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 748 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 848 },
			["Triyl|nightslayer"] = { 11, 6, 17, 699 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 967 },
			["Yodead|nightslayer"] = { 10, 4, 75, 968 },
			["Boombear|nightslayer"] = { 9, 4, 0, 769 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 996 },
			["Triylz|nightslayer"] = { 7, 6, -13, 997 },
			["Twangy|nightslayer"] = { 9, 4, 0, 784 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 836 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 834 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 1037 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 950 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 1059 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 879 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 903 },
			["Ynform|nightslayer"] = { 4, 5, -15, 903 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 1026 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 1030 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 1107 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 1106 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 925 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 879 },
			["Illness|nightslayer"] = { 3, 0, 22, 879 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 879 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 519 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 699 },
			["Qantas|nightslayer"] = { 2, 0, 22, 730 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 762 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 1059 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 762 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 519 },
		},
	},
}

