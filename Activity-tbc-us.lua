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
	built = 1798653511,
	builtText = "2026-12-30 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 520 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 681 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 535 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 520 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 700 },
			["Zofì|nightslayer"] = { 5, 7, 1, 700 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 650 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 520 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 700 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 700 },
			["Shigekazu|nightslayer"] = { 3, 0, 12, 713 },
			["Wílleh|nightslayer"] = { 3, 0, 12, 709 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 520 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 681 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 713 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 709 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 913 },
			["Triylz|nightslayer"] = { 15, 4, 12, 913 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 943 },
			["Tycat|nightslayer"] = { 6, 9, -115, 943 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 535 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 520 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 700 },
			["Zofì|nightslayer"] = { 5, 7, 1, 700 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 880 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 650 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 942 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 942 },
			["Willinek|nightslayer"] = { 6, 4, 66, 880 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 520 },
			["Myo|nightslayer"] = { 4, 4, -22, 834 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 700 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 834 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 700 },
			["Pae|nightslayer"] = { 3, 0, 44, 880 },
			["Pz|nightslayer"] = { 3, 0, 44, 1012 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 880 },
			["Visernx|nightslayer"] = { 2, 0, 4, 880 },
		},
	},
}

