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
	built = 1798639113,
	builtText = "2026-12-30 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 295 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 280 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 280 },
			["Peachnut|nightslayer"] = { 1, 0, 7, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 280 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 473 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 469 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 441 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 673 },
			["Triylz|nightslayer"] = { 15, 3, 25, 673 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 295 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 280 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 460 },
			["Zofì|nightslayer"] = { 5, 7, 1, 460 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 640 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 410 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 702 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 702 },
			["Willinek|nightslayer"] = { 6, 4, 66, 640 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 280 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 703 },
			["Myo|nightslayer"] = { 4, 4, -22, 595 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 460 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 595 },
			["Tycat|nightslayer"] = { 2, 6, -83, 703 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 460 },
			["Pae|nightslayer"] = { 3, 0, 44, 640 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 640 },
			["Visernx|nightslayer"] = { 2, 0, 4, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 280 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 441 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 473 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 469 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 673 },
			["Triylz|nightslayer"] = { 15, 4, 12, 673 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 703 },
			["Tycat|nightslayer"] = { 6, 9, -115, 703 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 295 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 280 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 460 },
			["Zofì|nightslayer"] = { 5, 7, 1, 460 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 640 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 410 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 702 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 702 },
			["Willinek|nightslayer"] = { 6, 4, 66, 640 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 280 },
			["Myo|nightslayer"] = { 4, 4, -22, 595 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 460 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 595 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 460 },
			["Pae|nightslayer"] = { 3, 0, 44, 640 },
			["Pz|nightslayer"] = { 3, 0, 44, 772 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 640 },
			["Visernx|nightslayer"] = { 2, 0, 4, 640 },
		},
	},
}

