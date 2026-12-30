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
	built = 1798617513,
	builtText = "2026-12-30 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 4, 3, 4, 54 },
			["Quirkymoans|dreamscythe"] = { 6, 0, 48, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 100 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 81 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 100 },
			["Zofì|nightslayer"] = { 5, 7, 1, 100 },
			["Peachnut|nightslayer"] = { 4, 7, -37, 54 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 50 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 100 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 100 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 100 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 100 },
			["Shigekazu|nightslayer"] = { 3, 0, 12, 113 },
			["Wílleh|nightslayer"] = { 3, 0, 12, 109 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 100 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 113 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 109 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 81 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 313 },
			["Triylz|nightslayer"] = { 15, 3, 25, 313 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 100 },
			["Zofì|nightslayer"] = { 5, 7, 1, 100 },
			["Peachnut|nightslayer"] = { 4, 7, -37, 54 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 280 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 50 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 342 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 342 },
			["Willinek|nightslayer"] = { 6, 4, 66, 280 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 343 },
			["Myo|nightslayer"] = { 4, 4, -22, 235 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 100 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 235 },
			["Tycat|nightslayer"] = { 2, 6, -83, 343 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 100 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 100 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 100 },
			["Pae|nightslayer"] = { 3, 0, 44, 280 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 280 },
			["Visernx|nightslayer"] = { 2, 0, 4, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 100 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 81 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 113 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 109 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 313 },
			["Triylz|nightslayer"] = { 15, 4, 12, 313 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 343 },
			["Tycat|nightslayer"] = { 6, 9, -115, 343 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 100 },
			["Zofì|nightslayer"] = { 5, 7, 1, 100 },
			["Peachnut|nightslayer"] = { 4, 7, -37, 54 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 280 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 50 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 342 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 342 },
			["Willinek|nightslayer"] = { 6, 4, 66, 280 },
			["Myo|nightslayer"] = { 4, 4, -22, 235 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 100 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 235 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 100 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 100 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 100 },
			["Pae|nightslayer"] = { 3, 0, 44, 280 },
			["Pz|nightslayer"] = { 3, 0, 44, 412 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 280 },
			["Visernx|nightslayer"] = { 2, 0, 4, 280 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 27, 36, -89, 100 },
			["Möxie|dreamscythe"] = { 29, 21, 81, 81 },
			["Peachnut|nightslayer"] = { 23, 21, 28, 54 },
			["Kipesh|nightslayer"] = { 19, 18, 24, 100 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 113 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 109 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 1329 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 1329 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1408 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 313 },
			["Triylz|nightslayer"] = { 15, 4, 12, 313 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 343 },
			["Tycat|nightslayer"] = { 6, 9, -115, 343 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 100 },
			["Zofì|nightslayer"] = { 5, 7, 1, 100 },
			["Boombear|nightslayer"] = { 6, 4, -14, 1429 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 280 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 50 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 342 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 342 },
			["Willinek|nightslayer"] = { 6, 4, 66, 280 },
			["Myo|nightslayer"] = { 4, 4, -22, 235 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 100 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 235 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 100 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 100 },
			["Pae|nightslayer"] = { 3, 0, 44, 280 },
			["Pz|nightslayer"] = { 3, 0, 44, 412 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1179 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1359 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 280 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1390 },
			["Visernx|nightslayer"] = { 2, 0, 4, 280 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1422 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1422 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1179 },
			["Triyl|nightslayer"] = { 0, 1, -14, 1359 },
		},
	},
}

