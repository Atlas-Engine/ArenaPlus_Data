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
	built = 1798657112,
	builtText = "2026-12-30 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 595 },
			["Peachnut|nightslayer"] = { 5, 3, 11, 580 },
			["Quirkymoans|dreamscythe"] = { 6, 0, 48, 710 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 580 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 580 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 580 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 741 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 773 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 769 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 973 },
			["Triylz|nightslayer"] = { 15, 4, 12, 973 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 1003 },
			["Tycat|nightslayer"] = { 6, 9, -115, 1003 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 595 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 580 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 760 },
			["Zofì|nightslayer"] = { 5, 7, 1, 760 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 940 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 710 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 1002 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 1002 },
			["Willinek|nightslayer"] = { 6, 4, 66, 940 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 580 },
			["Myo|nightslayer"] = { 4, 4, -22, 895 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 760 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 895 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 760 },
			["Pae|nightslayer"] = { 3, 0, 44, 940 },
			["Pz|nightslayer"] = { 3, 0, 44, 1072 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 940 },
			["Visernx|nightslayer"] = { 2, 0, 4, 940 },
		},
	},
}

