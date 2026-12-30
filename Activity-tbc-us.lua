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
	built = 1798613912,
	builtText = "2026-12-30 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 40 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 21 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 40 },
			["Zofì|nightslayer"] = { 5, 7, 1, 40 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 40 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 40 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 40 },
			["Peachnut|nightslayer"] = { 0, 4, -41, 40 },
			["Quirkymoans|dreamscythe"] = { 2, 2, 9, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 40 },
			["Shigekazu|nightslayer"] = { 3, 0, 12, 53 },
			["Wílleh|nightslayer"] = { 3, 0, 12, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 40 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 21 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 40 },
			["Zofì|nightslayer"] = { 5, 7, 1, 40 },
			["Shigekazu|nightslayer"] = { 8, 1, 34, 53 },
			["Wílleh|nightslayer"] = { 8, 1, 34, 49 },
			["Myo|nightslayer"] = { 4, 4, -22, 175 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 40 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 175 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 40 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 40 },
			["Peachnut|nightslayer"] = { 0, 4, -41, 40 },
			["Quirkymoans|dreamscythe"] = { 2, 2, 9, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 40 },
			["Möxie|dreamscythe"] = { 13, 12, 8, 21 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 53 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 49 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 253 },
			["Triylz|nightslayer"] = { 15, 3, 25, 253 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 40 },
			["Zofì|nightslayer"] = { 5, 7, 1, 40 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 220 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 282 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 282 },
			["Willinek|nightslayer"] = { 6, 4, 66, 220 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 283 },
			["Myo|nightslayer"] = { 4, 4, -22, 175 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 40 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 175 },
			["Tycat|nightslayer"] = { 2, 6, -83, 283 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 40 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 40 },
			["Peachnut|nightslayer"] = { 0, 4, -41, 40 },
			["Quirkymoans|dreamscythe"] = { 2, 2, 9, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 40 },
			["Pae|nightslayer"] = { 3, 0, 44, 220 },
			["Pz|nightslayer"] = { 3, 0, 44, 352 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 220 },
			["Visernx|nightslayer"] = { 2, 0, 4, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 21, 24, 40 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 21 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 53 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 49 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 253 },
			["Triylz|nightslayer"] = { 15, 4, 12, 253 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 283 },
			["Tycat|nightslayer"] = { 6, 9, -115, 283 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 40 },
			["Zofì|nightslayer"] = { 5, 7, 1, 40 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 220 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 282 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 282 },
			["Willinek|nightslayer"] = { 6, 4, 66, 220 },
			["Myo|nightslayer"] = { 4, 4, -22, 175 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 40 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 175 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 40 },
			["Kipesh|nightslayer"] = { 0, 4, -41, 40 },
			["Peachnut|nightslayer"] = { 0, 4, -41, 40 },
			["Quirkymoans|dreamscythe"] = { 2, 2, 9, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 40 },
			["Pae|nightslayer"] = { 3, 0, 44, 220 },
			["Pz|nightslayer"] = { 3, 0, 44, 352 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 220 },
			["Visernx|nightslayer"] = { 2, 0, 4, 220 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 27, 36, -89, 40 },
			["Möxie|dreamscythe"] = { 29, 21, 81, 21 },
			["Kipesh|nightslayer"] = { 19, 18, 24, 40 },
			["Peachnut|nightslayer"] = { 19, 18, 24, 40 },
			["Shigekazu|nightslayer"] = { 17, 10, 13, 53 },
			["Wílleh|nightslayer"] = { 17, 10, 13, 49 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 1269 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 1269 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 1348 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 253 },
			["Triylz|nightslayer"] = { 15, 4, 12, 253 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 283 },
			["Tycat|nightslayer"] = { 6, 9, -115, 283 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 40 },
			["Zofì|nightslayer"] = { 5, 7, 1, 40 },
			["Boombear|nightslayer"] = { 6, 4, -14, 1369 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 220 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 282 },
			["Twangy|nightslayer"] = { 6, 4, -14, 1384 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 282 },
			["Willinek|nightslayer"] = { 6, 4, 66, 220 },
			["Myo|nightslayer"] = { 4, 4, -22, 175 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 40 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 175 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 40 },
			["Quirkymoans|dreamscythe"] = { 2, 2, 9, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, 2, 40 },
			["Pae|nightslayer"] = { 3, 0, 44, 220 },
			["Pz|nightslayer"] = { 3, 0, 44, 352 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1119 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 1299 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 220 },
			["Qantas|nightslayer"] = { 2, 0, 22, 1330 },
			["Visernx|nightslayer"] = { 2, 0, 4, 220 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 1362 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 1362 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1119 },
			["Triyl|nightslayer"] = { 0, 1, -14, 1299 },
		},
	},
}

