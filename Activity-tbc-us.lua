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
	built = 1798606710,
	builtText = "2026-12-29 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Myo|nightslayer"] = { 4, 4, -22, 54 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 54 },
			["Shigekazu|nightslayer"] = { 5, 1, 22, 49 },
			["Wílleh|nightslayer"] = { 5, 1, 22, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 13, 6, 28, 49 },
			["Wílleh|nightslayer"] = { 13, 6, 28, 50 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 133 },
			["Triylz|nightslayer"] = { 15, 3, 25, 132 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 100 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 162 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 162 },
			["Willinek|nightslayer"] = { 6, 4, 66, 100 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 163 },
			["Myo|nightslayer"] = { 4, 4, -22, 54 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 54 },
			["Tycat|nightslayer"] = { 2, 6, -83, 163 },
			["Pae|nightslayer"] = { 3, 0, 44, 100 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 100 },
			["Visernx|nightslayer"] = { 2, 0, 4, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 133 },
			["Shigekazu|nightslayer"] = { 13, 6, 28, 49 },
			["Triylz|nightslayer"] = { 15, 4, 12, 132 },
			["Wílleh|nightslayer"] = { 13, 6, 28, 50 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 163 },
			["Tycat|nightslayer"] = { 6, 9, -115, 163 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 100 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 162 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 162 },
			["Willinek|nightslayer"] = { 6, 4, 66, 100 },
			["Myo|nightslayer"] = { 4, 4, -22, 54 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 54 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 239 },
			["Pae|nightslayer"] = { 3, 0, 44, 100 },
			["Pz|nightslayer"] = { 3, 0, 44, 232 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 100 },
			["Visernx|nightslayer"] = { 2, 0, 4, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 133 },
			["Shigekazu|nightslayer"] = { 13, 6, 28, 49 },
			["Triylz|nightslayer"] = { 15, 4, 12, 132 },
			["Wílleh|nightslayer"] = { 13, 6, 28, 50 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 163 },
			["Tycat|nightslayer"] = { 6, 9, -115, 163 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 100 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 162 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 162 },
			["Willinek|nightslayer"] = { 6, 4, 66, 100 },
			["Myo|nightslayer"] = { 4, 4, -22, 54 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 54 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 239 },
			["Pae|nightslayer"] = { 3, 0, 44, 100 },
			["Pz|nightslayer"] = { 3, 0, 44, 232 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 100 },
			["Visernx|nightslayer"] = { 2, 0, 4, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 1141 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 1140 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 1327 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 1322 },
			["Möxie|dreamscythe"] = { 16, 13, 63, 239 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 1149 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 1149 },
			["Shigekazu|nightslayer"] = { 14, 10, 1, 49 },
			["Wílleh|nightslayer"] = { 14, 10, 1, 50 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1228 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 133 },
			["Triylz|nightslayer"] = { 15, 4, 12, 132 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 1328 },
			["Triyl|nightslayer"] = { 11, 6, 17, 1178 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 163 },
			["Tycat|nightslayer"] = { 6, 9, -115, 163 },
			["Boombear|nightslayer"] = { 9, 4, 0, 1249 },
			["Oppose|nightslayer"] = { 7, 6, 21, 1393 },
			["Twangy|nightslayer"] = { 9, 4, 0, 1264 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 1430 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 100 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 162 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 1358 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 162 },
			["Willinek|nightslayer"] = { 6, 4, 66, 100 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 1383 },
			["Ynform|nightslayer"] = { 4, 5, -15, 1383 },
			["Myo|nightslayer"] = { 4, 4, -22, 54 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 54 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 1405 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 1358 },
			["Illness|nightslayer"] = { 3, 0, 22, 1358 },
			["Pae|nightslayer"] = { 3, 0, 44, 100 },
			["Pz|nightslayer"] = { 3, 0, 44, 232 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 1358 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 998 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1178 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 100 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1210 },
			["Visernx|nightslayer"] = { 2, 0, 4, 100 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1242 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1242 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 998 },
		},
	},
}

