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
	built = 1798603114,
	builtText = "2026-12-29 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Onfarm|nightslayer"] = { 6, 4, 13, 40 },
			["Willinek|nightslayer"] = { 6, 4, 66, 40 },
			["Pae|nightslayer"] = { 3, 0, 44, 40 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 40 },
			["Visernx|nightslayer"] = { 2, 0, 4, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 73 },
			["Triylz|nightslayer"] = { 15, 3, 25, 73 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 85 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 85 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 40 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 102 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 102 },
			["Willinek|nightslayer"] = { 6, 4, 66, 40 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 103 },
			["Tycat|nightslayer"] = { 2, 6, -83, 103 },
			["Möxie|dreamscythe"] = { 0, 4, -10, 179 },
			["Pae|nightslayer"] = { 3, 0, 44, 40 },
			["Pz|nightslayer"] = { 3, 0, 44, 172 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 40 },
			["Visernx|nightslayer"] = { 2, 0, 4, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 73 },
			["Triylz|nightslayer"] = { 15, 4, 12, 73 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 103 },
			["Tycat|nightslayer"] = { 6, 9, -115, 103 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 85 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 85 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 40 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 102 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 102 },
			["Willinek|nightslayer"] = { 6, 4, 66, 40 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 179 },
			["Pae|nightslayer"] = { 3, 0, 44, 40 },
			["Pz|nightslayer"] = { 3, 0, 44, 172 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 40 },
			["Visernx|nightslayer"] = { 2, 0, 4, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 73 },
			["Triylz|nightslayer"] = { 15, 4, 12, 73 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 103 },
			["Tycat|nightslayer"] = { 6, 9, -115, 103 },
			["Shigekazu|nightslayer"] = { 8, 5, 6, 85 },
			["Wílleh|nightslayer"] = { 8, 5, 6, 85 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 40 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 102 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 102 },
			["Willinek|nightslayer"] = { 6, 4, 66, 40 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 179 },
			["Pae|nightslayer"] = { 3, 0, 44, 40 },
			["Pz|nightslayer"] = { 3, 0, 44, 172 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 40 },
			["Visernx|nightslayer"] = { 2, 0, 4, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 1081 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 1080 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 1268 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 1262 },
			["Doobmaxtwo|nightslayer"] = { 19, 10, -28, 73 },
			["Möxie|dreamscythe"] = { 16, 13, 63, 179 },
			["Triylz|nightslayer"] = { 19, 10, -29, 73 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 1089 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 1089 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1168 },
			["Shigekazu|nightslayer"] = { 9, 9, -21, 85 },
			["Wílleh|nightslayer"] = { 9, 9, -21, 85 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 1268 },
			["Triyl|nightslayer"] = { 11, 6, 17, 1119 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 103 },
			["Tycat|nightslayer"] = { 6, 9, -115, 103 },
			["Boombear|nightslayer"] = { 9, 4, 0, 1189 },
			["Oppose|nightslayer"] = { 7, 6, 21, 1333 },
			["Palapapa|nightslayer"] = { 9, 4, 25, 1387 },
			["Twangy|nightslayer"] = { 9, 4, 0, 1204 },
			["Yodead|nightslayer"] = { 9, 4, 61, 1388 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 1370 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 40 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 102 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 1299 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 102 },
			["Willinek|nightslayer"] = { 6, 4, 66, 40 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 1323 },
			["Ynform|nightslayer"] = { 4, 5, -15, 1323 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 1345 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 1299 },
			["Illness|nightslayer"] = { 3, 0, 22, 1299 },
			["Pae|nightslayer"] = { 3, 0, 44, 40 },
			["Pz|nightslayer"] = { 3, 0, 44, 172 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 1299 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 939 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1119 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 40 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1150 },
			["Visernx|nightslayer"] = { 2, 0, 4, 40 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1182 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1182 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 939 },
		},
	},
}

