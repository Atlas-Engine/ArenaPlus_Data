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
	built = 1798585112,
	builtText = "2026-12-29 05:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Blueskies|dreamscythe"] = { 1, 1, 9, 639 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 639 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 781 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 780 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 967 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 962 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 819 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 789 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 789 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 819 },
			["Oppose|nightslayer"] = { 13, 7, 51, 1033 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 868 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 968 },
			["Triyl|nightslayer"] = { 11, 6, 17, 819 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 1087 },
			["Yodead|nightslayer"] = { 10, 4, 75, 1088 },
			["Boombear|nightslayer"] = { 9, 4, 0, 889 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 1116 },
			["Triylz|nightslayer"] = { 7, 6, -13, 1117 },
			["Twangy|nightslayer"] = { 9, 4, 0, 904 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 956 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 954 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 1157 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 1070 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 1179 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 999 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 1023 },
			["Ynform|nightslayer"] = { 4, 5, -15, 1023 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 1146 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 1150 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 1227 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 1226 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 1045 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 999 },
			["Illness|nightslayer"] = { 3, 0, 22, 999 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 999 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 639 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 819 },
			["Qantas|nightslayer"] = { 2, 0, 22, 850 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 882 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 1179 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 882 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 639 },
		},
	},
}

