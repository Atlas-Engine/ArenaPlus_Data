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
	built = 1798635511,
	builtText = "2026-12-30 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 5, 3, 11, 235 },
			["Peachnut|nightslayer"] = { 5, 3, 11, 220 },
			["Quirkymoans|dreamscythe"] = { 6, 0, 48, 350 },
			["Wzbx|dreamscythe"] = { 6, 0, 43, 220 },
			["Gzlol|dreamscythe"] = { 0, 1, -13, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 220 },
			["Möxie|dreamscythe"] = { 13, 12, 8, 381 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 413 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 409 },
			["Doobmaxtwo|nightslayer"] = { 15, 3, 25, 613 },
			["Triylz|nightslayer"] = { 15, 3, 25, 613 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 235 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 220 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 400 },
			["Zofì|nightslayer"] = { 5, 7, 1, 400 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 580 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 350 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 642 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 642 },
			["Willinek|nightslayer"] = { 6, 4, 66, 580 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 220 },
			["Fannypacker|nightslayer"] = { 2, 6, -83, 643 },
			["Myo|nightslayer"] = { 4, 4, -22, 534 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 400 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 534 },
			["Tycat|nightslayer"] = { 2, 6, -83, 643 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 400 },
			["Pae|nightslayer"] = { 3, 0, 44, 580 },
			["Pz|nightslayer"] = { 3, 0, 44, 712 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 580 },
			["Visernx|nightslayer"] = { 2, 0, 4, 580 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 22, 11, 220 },
			["Möxie|dreamscythe"] = { 14, 14, 5, 381 },
			["Shigekazu|nightslayer"] = { 16, 6, 40, 413 },
			["Wílleh|nightslayer"] = { 16, 6, 40, 409 },
			["Doobmaxtwo|nightslayer"] = { 15, 4, 12, 613 },
			["Triylz|nightslayer"] = { 15, 4, 12, 613 },
			["Fannypacker|nightslayer"] = { 6, 9, -115, 643 },
			["Tycat|nightslayer"] = { 6, 9, -115, 643 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 235 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 220 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 400 },
			["Zofì|nightslayer"] = { 5, 7, 1, 400 },
			["Onfarm|nightslayer"] = { 6, 4, 13, 580 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 350 },
			["Resisteur|nightslayer"] = { 5, 5, 12, 642 },
			["Vajcrusha|nightslayer"] = { 5, 5, -11, 642 },
			["Willinek|nightslayer"] = { 6, 4, 66, 580 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 220 },
			["Myo|nightslayer"] = { 4, 4, -22, 534 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 400 },
			["Tusamak|nightslayer"] = { 4, 4, -22, 534 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 400 },
			["Pae|nightslayer"] = { 3, 0, 44, 580 },
			["Pz|nightslayer"] = { 3, 0, 44, 712 },
			["Pridiceqt|nightslayer"] = { 2, 0, 4, 580 },
			["Visernx|nightslayer"] = { 2, 0, 4, 580 },
		},
	},
}

