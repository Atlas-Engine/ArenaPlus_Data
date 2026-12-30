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
	built = 1798592313,
	builtText = "2026-12-29 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 12 },
			["Tycat|nightslayer"] = { 4, 3, -32, 11 },
			["Möxie|dreamscythe"] = { 1, 2, -3, 40 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 40 },
			["Triylz|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 12 },
			["Tycat|nightslayer"] = { 4, 3, -32, 11 },
			["Möxie|dreamscythe"] = { 1, 2, -3, 40 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 40 },
			["Triylz|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 12 },
			["Tycat|nightslayer"] = { 4, 3, -32, 11 },
			["Möxie|dreamscythe"] = { 1, 2, -3, 40 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 40 },
			["Triylz|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 12 },
			["Tycat|nightslayer"] = { 4, 3, -32, 11 },
			["Möxie|dreamscythe"] = { 1, 2, -3, 40 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 40 },
			["Triylz|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 901 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 900 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 1087 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 1082 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 939 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 909 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 909 },
			["Möxie|dreamscythe"] = { 16, 9, 73, 40 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 988 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 1088 },
			["Triyl|nightslayer"] = { 11, 6, 17, 939 },
			["Oppose|nightslayer"] = { 8, 7, 24, 1153 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 1207 },
			["Doobmaxtwo|nightslayer"] = { 7, 7, -25, 40 },
			["Triylz|nightslayer"] = { 7, 7, -26, 40 },
			["Yodead|nightslayer"] = { 10, 4, 75, 1208 },
			["Boombear|nightslayer"] = { 9, 4, 0, 1009 },
			["Twangy|nightslayer"] = { 9, 4, 0, 1024 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 1076 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 1074 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 1277 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 1190 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 1299 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 1119 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 1143 },
			["Ynform|nightslayer"] = { 4, 5, -15, 1143 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 1266 },
			["Fannypacker|nightslayer"] = { 4, 3, -32, 12 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 1270 },
			["Tycat|nightslayer"] = { 4, 3, -32, 11 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 1347 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 1346 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 1165 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 1119 },
			["Illness|nightslayer"] = { 3, 0, 22, 1119 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 1119 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 759 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 939 },
			["Qantas|nightslayer"] = { 2, 0, 22, 970 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1002 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 1299 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1002 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 759 },
		},
	},
}

