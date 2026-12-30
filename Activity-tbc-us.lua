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
	built = 1798599514,
	builtText = "2026-12-29 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 13 },
			["Triylz|nightslayer"] = { 15, 3, 25, 13 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 25 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 25 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 42 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 42 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 43 },
			["Tycat|nightslayer"] = { 2, 6, -83, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 13 },
			["Triylz|nightslayer"] = { 15, 4, 12, 13 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 43 },
			["Tycat|nightslayer"] = { 6, 9, -115, 43 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 25 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 25 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 42 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 42 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 119 },
			["Pz|nightslayer"] = { 3, 0, 44, 112 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 13 },
			["Triylz|nightslayer"] = { 15, 4, 12, 13 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 43 },
			["Tycat|nightslayer"] = { 6, 9, -115, 43 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 25 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 25 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 42 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 42 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 119 },
			["Pz|nightslayer"] = { 3, 0, 44, 112 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 13 },
			["Triylz|nightslayer"] = { 15, 4, 12, 13 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 43 },
			["Tycat|nightslayer"] = { 6, 9, -115, 43 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 25 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 25 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 42 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 42 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 119 },
			["Pz|nightslayer"] = { 3, 0, 44, 112 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 1021 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 1020 },
			["Doobmaxtwo|nightslayer"] = { 22, 10, 0, 13 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 1208 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 1202 },
			["Triylz|nightslayer"] = { 22, 10, -1, 13 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 1059 },
			["Möxie|dreamscythe"] = { 16, 13, 63, 119 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 1029 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 1029 },
			["Shigekazu|nightslayer"] = { 11, 14, -63, 25 },
			["Wílleh|nightslayer"] = { 11, 14, -63, 25 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1108 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 1208 },
			["Triyl|nightslayer"] = { 11, 6, 17, 1059 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 43 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 1327 },
			["Tycat|nightslayer"] = { 6, 9, -115, 43 },
			["Yodead|nightslayer"] = { 10, 4, 75, 1328 },
			["Boombear|nightslayer"] = { 9, 4, 0, 1129 },
			["Oppose|nightslayer"] = { 7, 6, 21, 1273 },
			["Twangy|nightslayer"] = { 9, 4, 0, 1144 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 1397 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 1310 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 42 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 1419 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 1239 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 42 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 1263 },
			["Ynform|nightslayer"] = { 4, 5, -15, 1263 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 1386 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 1390 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 1285 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 1239 },
			["Illness|nightslayer"] = { 3, 0, 22, 1239 },
			["Pz|nightslayer"] = { 3, 0, 44, 112 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 1239 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 879 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1059 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1090 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1122 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 1419 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1122 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 879 },
		},
	},
}

