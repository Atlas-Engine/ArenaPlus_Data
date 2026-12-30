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
	built = 1798631912,
	builtText = "2026-12-30 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 175 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 160 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 160 },
			["Peachnut|nightslayer"] = { 1, 0, 7, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 160 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 321 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 175 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 160 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 340 },
			["Zofì|nightslayer"] = { 5, 7, 1, 340 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 290 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 160 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 340 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 340 },
			["Shigekazu|nightslayer"] = { 3, 0, 12, 353 },
			["Wílleh|nightslayer"] = { 3, 0, 12, 349 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 160 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 321 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 353 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 349 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 553 },
			["Triylz|nightslayer"] = { 15, 4, 12, 553 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 583 },
			["Tycat|nightslayer"] = { 6, 9, -115, 583 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 175 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 160 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 340 },
			["Zofì|nightslayer"] = { 5, 7, 1, 340 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 520 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 290 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 582 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 582 },
			["Willinek|nightslayer"] = { 6, 4, 66, 520 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 160 },
			["Myo|nightslayer"] = { 4, 4, -22, 475 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 340 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 475 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 340 },
			["Pae|nightslayer"] = { 3, 0, 44, 520 },
			["Pz|nightslayer"] = { 3, 0, 44, 652 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 520 },
			["Visernx|nightslayer"] = { 2, 0, 4, 520 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 160 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 321 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 353 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 349 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 553 },
			["Triylz|nightslayer"] = { 15, 4, 12, 553 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 583 },
			["Tycat|nightslayer"] = { 6, 9, -115, 583 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 175 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 160 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 340 },
			["Zofì|nightslayer"] = { 5, 7, 1, 340 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 520 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 290 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 582 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 582 },
			["Willinek|nightslayer"] = { 6, 4, 66, 520 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 160 },
			["Myo|nightslayer"] = { 4, 4, -22, 475 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 340 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 475 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 340 },
			["Pae|nightslayer"] = { 3, 0, 44, 520 },
			["Pz|nightslayer"] = { 3, 0, 44, 652 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1419 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 520 },
			["Visernx|nightslayer"] = { 2, 0, 4, 520 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1419 },
		},
	},
}

