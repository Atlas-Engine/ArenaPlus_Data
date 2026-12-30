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
	built = 1798595913,
	builtText = "2026-12-29 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 0, 4, -10, 59 },
			["Pz|nightslayer"] = { 3, 0, 44, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 72 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 59 },
			["Tycat|nightslayer"] = { 4, 3, -32, 71 },
			["Pz|nightslayer"] = { 3, 0, 44, 52 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 100 },
			["Triylz|nightslayer"] = { 0, 1, -13, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 72 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 59 },
			["Tycat|nightslayer"] = { 4, 3, -32, 71 },
			["Pz|nightslayer"] = { 3, 0, 44, 52 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 100 },
			["Triylz|nightslayer"] = { 0, 1, -13, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 4, 3, -32, 72 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 59 },
			["Tycat|nightslayer"] = { 4, 3, -32, 71 },
			["Pz|nightslayer"] = { 3, 0, 44, 52 },
			["Doobmaxtwo|nightslayer"] = { 0, 1, -13, 100 },
			["Triylz|nightslayer"] = { 0, 1, -13, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 961 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 960 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 1147 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 1142 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 999 },
			["Möxie|dreamscythe"] = { 16, 13, 63, 59 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 969 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 969 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1048 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 1148 },
			["Triyl|nightslayer"] = { 11, 6, 17, 999 },
			["Oppose|nightslayer"] = { 8, 7, 24, 1213 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 1267 },
			["Doobmaxtwo|nightslayer"] = { 7, 7, -25, 100 },
			["Triylz|nightslayer"] = { 7, 7, -26, 100 },
			["Yodead|nightslayer"] = { 10, 4, 75, 1268 },
			["Boombear|nightslayer"] = { 9, 4, 0, 1069 },
			["Twangy|nightslayer"] = { 9, 4, 0, 1084 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 1136 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 1134 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 1337 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 1250 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 1359 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 1179 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 1203 },
			["Ynform|nightslayer"] = { 4, 5, -15, 1203 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 1326 },
			["Fannypacker|nightslayer"] = { 4, 3, -32, 72 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 1330 },
			["Tycat|nightslayer"] = { 4, 3, -32, 71 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 1407 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 1406 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 1225 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 1179 },
			["Illness|nightslayer"] = { 3, 0, 22, 1179 },
			["Pz|nightslayer"] = { 3, 0, 44, 52 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 1179 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 819 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 999 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1030 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1062 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 1359 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1062 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 819 },
		},
	},
}

