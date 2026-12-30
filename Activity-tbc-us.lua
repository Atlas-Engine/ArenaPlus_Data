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
	built = 1798621112,
	builtText = "2026-12-30 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 160 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 141 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 160 },
			["Zofì|nightslayer"] = { 5, 7, 1, 160 },
			["Peachnut|nightslayer"] = { 4, 7, -37, 114 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 110 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 160 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 160 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 160 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 160 },
			["Shigekazu|nightslayer"] = { 3, 0, 12, 173 },
			["Wílleh|nightslayer"] = { 3, 0, 12, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 160 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 141 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 160 },
			["Zofì|nightslayer"] = { 5, 7, 1, 160 },
			["Peachnut|nightslayer"] = { 4, 7, -37, 114 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 340 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 110 },
			["Willinek|nightslayer"] = { 6, 4, 66, 340 },
			["Shigekazu|nightslayer"] = { 8, 1, 34, 173 },
			["Wílleh|nightslayer"] = { 8, 1, 34, 169 },
			["Myo|nightslayer"] = { 4, 4, -22, 295 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 160 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 295 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 160 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 160 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 160 },
			["Pae|nightslayer"] = { 3, 0, 44, 340 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 340 },
			["Visernx|nightslayer"] = { 2, 0, 4, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 160 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 141 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 173 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 169 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 373 },
			["Triylz|nightslayer"] = { 15, 4, 12, 373 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 403 },
			["Tycat|nightslayer"] = { 6, 9, -115, 403 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 160 },
			["Zofì|nightslayer"] = { 5, 7, 1, 160 },
			["Peachnut|nightslayer"] = { 4, 7, -37, 114 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 340 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 110 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 402 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 402 },
			["Willinek|nightslayer"] = { 6, 4, 66, 340 },
			["Myo|nightslayer"] = { 4, 4, -22, 295 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 160 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 295 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 160 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 160 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 160 },
			["Pae|nightslayer"] = { 3, 0, 44, 340 },
			["Pz|nightslayer"] = { 3, 0, 44, 472 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 340 },
			["Visernx|nightslayer"] = { 2, 0, 4, 340 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 27, 36, -89, 160 },
			["Möxie|dreamscythe"] = { 29, 21, 81, 141 },
			["Peachnut|nightslayer"] = { 23, 21, 28, 114 },
			["Kipesh|nightslayer"] = { 19, 18, 24, 160 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 173 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 169 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 1389 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 1389 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 373 },
			["Triylz|nightslayer"] = { 15, 4, 12, 373 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 403 },
			["Tycat|nightslayer"] = { 6, 9, -115, 403 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 160 },
			["Zofì|nightslayer"] = { 5, 7, 1, 160 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 340 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 110 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 402 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 402 },
			["Willinek|nightslayer"] = { 6, 4, 66, 340 },
			["Myo|nightslayer"] = { 4, 4, -22, 295 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 160 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 295 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 160 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 160 },
			["Pae|nightslayer"] = { 3, 0, 44, 340 },
			["Pz|nightslayer"] = { 3, 0, 44, 472 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1239 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1419 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 340 },
			["Visernx|nightslayer"] = { 2, 0, 4, 340 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1239 },
			["Triyl|nightslayer"] = { 0, 1, -14, 1419 },
		},
	},
}

