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
	built = 1798667912,
	builtText = "2026-12-30 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 760 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 921 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 953 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 949 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 1153 },
			["Triylz|nightslayer"] = { 15, 4, 12, 1153 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 1183 },
			["Tycat|nightslayer"] = { 6, 9, -115, 1183 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 775 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 760 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 940 },
			["Zofì|nightslayer"] = { 5, 7, 1, 940 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 1120 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 890 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 1182 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 1182 },
			["Willinek|nightslayer"] = { 6, 4, 66, 1120 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 760 },
			["Myo|nightslayer"] = { 4, 4, -22, 1075 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 940 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 1075 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 940 },
			["Pae|nightslayer"] = { 3, 0, 44, 1120 },
			["Pz|nightslayer"] = { 3, 0, 44, 1252 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 1120 },
			["Visernx|nightslayer"] = { 2, 0, 4, 1120 },
		},
	},
}

