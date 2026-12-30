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
	built = 1798624712,
	builtText = "2026-12-30 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 55 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 40 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 40 },
			["Peachnut|nightslayer"] = { 1, 0, 7, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 55 },
			["Peachnut|nightslayer"] = { 5, 3, 11, 40 },
			["Quirkymoans|dreamscythe"] = { 6, 0, 48, 170 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 40 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 40 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 201 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 55 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 40 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 220 },
			["Zofì|nightslayer"] = { 5, 7, 1, 220 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 170 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 40 },
			["Shigekazu|nightslayer"] = { 8, 1, 34, 233 },
			["Wílleh|nightslayer"] = { 8, 1, 34, 229 },
			["Myo|nightslayer"] = { 4, 4, -22, 355 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 220 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 355 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 40 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 201 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 233 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 229 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 433 },
			["Triylz|nightslayer"] = { 15, 4, 12, 433 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 463 },
			["Tycat|nightslayer"] = { 6, 9, -115, 463 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 55 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 40 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 220 },
			["Zofì|nightslayer"] = { 5, 7, 1, 220 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 400 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 170 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 462 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 462 },
			["Willinek|nightslayer"] = { 6, 4, 66, 400 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 40 },
			["Myo|nightslayer"] = { 4, 4, -22, 355 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 220 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 355 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 220 },
			["Pae|nightslayer"] = { 3, 0, 44, 400 },
			["Pz|nightslayer"] = { 3, 0, 44, 532 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 400 },
			["Visernx|nightslayer"] = { 2, 0, 4, 400 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 40 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 201 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 233 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 229 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 433 },
			["Peachnut|nightslayer"] = { 9, 10, -8, 40 },
			["Triylz|nightslayer"] = { 15, 4, 12, 433 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 463 },
			["Tycat|nightslayer"] = { 6, 9, -115, 463 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 55 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 220 },
			["Zofì|nightslayer"] = { 5, 7, 1, 220 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 400 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 170 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 462 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 462 },
			["Willinek|nightslayer"] = { 6, 4, 66, 400 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 40 },
			["Myo|nightslayer"] = { 4, 4, -22, 355 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 220 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 355 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 220 },
			["Pae|nightslayer"] = { 3, 0, 44, 400 },
			["Pz|nightslayer"] = { 3, 0, 44, 532 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1299 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 400 },
			["Visernx|nightslayer"] = { 2, 0, 4, 400 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1299 },
		},
	},
}

