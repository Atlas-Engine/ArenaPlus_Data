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
	built = 1798628312,
	builtText = "2026-12-30 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 115 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 100 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 100 },
			["Peachnut|nightslayer"] = { 1, 0, 7, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 100 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 261 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 115 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 100 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 280 },
			["Zofì|nightslayer"] = { 5, 7, 1, 280 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 230 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 100 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 280 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 280 },
			["Shigekazu|nightslayer"] = { 3, 0, 12, 293 },
			["Wílleh|nightslayer"] = { 3, 0, 12, 289 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 100 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 261 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 293 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 289 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 493 },
			["Triylz|nightslayer"] = { 15, 4, 12, 493 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 523 },
			["Tycat|nightslayer"] = { 6, 9, -115, 523 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 115 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 100 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 280 },
			["Zofì|nightslayer"] = { 5, 7, 1, 280 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 460 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 230 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 522 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 522 },
			["Willinek|nightslayer"] = { 6, 4, 66, 460 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 100 },
			["Myo|nightslayer"] = { 4, 4, -22, 415 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 280 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 415 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 280 },
			["Pae|nightslayer"] = { 3, 0, 44, 460 },
			["Pz|nightslayer"] = { 3, 0, 44, 592 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 460 },
			["Visernx|nightslayer"] = { 2, 0, 4, 460 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 100 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 261 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 293 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 289 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 493 },
			["Triylz|nightslayer"] = { 15, 4, 12, 493 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 523 },
			["Tycat|nightslayer"] = { 6, 9, -115, 523 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 115 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 100 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 280 },
			["Zofì|nightslayer"] = { 5, 7, 1, 280 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 460 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 230 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 522 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 522 },
			["Willinek|nightslayer"] = { 6, 4, 66, 460 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 100 },
			["Myo|nightslayer"] = { 4, 4, -22, 415 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 280 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 415 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 280 },
			["Pae|nightslayer"] = { 3, 0, 44, 460 },
			["Pz|nightslayer"] = { 3, 0, 44, 592 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 1359 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 460 },
			["Visernx|nightslayer"] = { 2, 0, 4, 460 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 1359 },
		},
	},
}

