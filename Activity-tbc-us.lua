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
	built = 1798610312,
	builtText = "2026-12-30 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Onfarm|nightslayer"] = { 6, 4, 13, 160 },
			["Willinek|nightslayer"] = { 6, 4, 66, 160 },
			["Myo|nightslayer"] = { 4, 4, -22, 115 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 115 },
			["Shigekazu|nightslayer"] = { 5, 1, 22, 109 },
			["Wílleh|nightslayer"] = { 5, 1, 22, 110 },
			["Pae|nightslayer"] = { 3, 0, 44, 160 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 160 },
			["Visernx|nightslayer"] = { 2, 0, 4, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 193 },
			["Shigekazu|nightslayer"] = { 13, 6, 28, 109 },
			["Triylz|nightslayer"] = { 15, 4, 12, 193 },
			["Wílleh|nightslayer"] = { 13, 6, 28, 110 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 223 },
			["Tycat|nightslayer"] = { 6, 9, -115, 223 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 160 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 222 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 222 },
			["Willinek|nightslayer"] = { 6, 4, 66, 160 },
			["Myo|nightslayer"] = { 4, 4, -22, 115 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 115 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 299 },
			["Pae|nightslayer"] = { 3, 0, 44, 160 },
			["Pz|nightslayer"] = { 3, 0, 44, 292 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 160 },
			["Visernx|nightslayer"] = { 2, 0, 4, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 193 },
			["Shigekazu|nightslayer"] = { 13, 6, 28, 109 },
			["Triylz|nightslayer"] = { 15, 4, 12, 193 },
			["Wílleh|nightslayer"] = { 13, 6, 28, 110 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 223 },
			["Tycat|nightslayer"] = { 6, 9, -115, 223 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 160 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 222 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 222 },
			["Willinek|nightslayer"] = { 6, 4, 66, 160 },
			["Myo|nightslayer"] = { 4, 4, -22, 115 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 115 },
			["Möxie|dreamscythe"] = { 1, 6, -13, 299 },
			["Pae|nightslayer"] = { 3, 0, 44, 160 },
			["Pz|nightslayer"] = { 3, 0, 44, 292 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 160 },
			["Visernx|nightslayer"] = { 2, 0, 4, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 1201 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 1200 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 1387 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 1382 },
			["Möxie|dreamscythe"] = { 16, 13, 63, 299 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 1209 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 1209 },
			["Shigekazu|nightslayer"] = { 14, 10, 1, 109 },
			["Wílleh|nightslayer"] = { 14, 10, 1, 110 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1288 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 193 },
			["Triylz|nightslayer"] = { 15, 4, 12, 193 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 1388 },
			["Triyl|nightslayer"] = { 11, 6, 17, 1239 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 223 },
			["Tycat|nightslayer"] = { 6, 9, -115, 223 },
			["Boombear|nightslayer"] = { 9, 4, 0, 1309 },
			["Twangy|nightslayer"] = { 9, 4, 0, 1324 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 160 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 222 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 1419 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 222 },
			["Willinek|nightslayer"] = { 6, 4, 66, 160 },
			["Myo|nightslayer"] = { 4, 4, -22, 115 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 115 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 1419 },
			["Illness|nightslayer"] = { 3, 0, 22, 1419 },
			["Pae|nightslayer"] = { 3, 0, 44, 160 },
			["Pz|nightslayer"] = { 3, 0, 44, 292 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 1419 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1059 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1239 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 160 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1270 },
			["Visernx|nightslayer"] = { 2, 0, 4, 160 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1302 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1302 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1059 },
		},
	},
}

