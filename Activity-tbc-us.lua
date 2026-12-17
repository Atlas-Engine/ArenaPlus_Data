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
	built = 1797487111,
	builtText = "2026-12-17 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Magechamp|nightslayer"] = { 8, 5, 21, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 14, 1, 76, 150 },
			["Yodead|nightslayer"] = { 14, 1, 80, 154 },
			["Magechamp|nightslayer"] = { 8, 5, 21, 18 },
			["Kohhan|nightslayer"] = { 6, 6, -31, 144 },
			["Triyl|nightslayer"] = { 6, 6, -31, 151 },
			["Gzlol|dreamscythe"] = { 2, 9, -38, 160 },
			["Swiftys|dreamscythe"] = { 2, 9, -59, 160 },
			["Cornyxd|nightslayer"] = { 0, 3, -33, 160 },
			["Ynform|nightslayer"] = { 0, 3, -33, 160 },
			["Peppinö|dreamscythe"] = { 0, 1, -9, 160 },
			["Rosoma|dreamscythe"] = { 0, 1, -9, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 14, 1, 76, 150 },
			["Yodead|nightslayer"] = { 14, 1, 80, 154 },
			["Magechamp|nightslayer"] = { 8, 5, 21, 18 },
			["Kohhan|nightslayer"] = { 6, 6, -31, 144 },
			["Triyl|nightslayer"] = { 6, 6, -31, 151 },
			["Gzlol|dreamscythe"] = { 2, 9, -38, 160 },
			["Swiftys|dreamscythe"] = { 2, 9, -59, 160 },
			["Cornyxd|nightslayer"] = { 0, 3, -33, 160 },
			["Ynform|nightslayer"] = { 0, 3, -33, 160 },
			["Peppinö|dreamscythe"] = { 0, 1, -9, 160 },
			["Rosoma|dreamscythe"] = { 0, 1, -9, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 14, 1, 76, 150 },
			["Yodead|nightslayer"] = { 14, 1, 80, 154 },
			["Magechamp|nightslayer"] = { 8, 5, 21, 18 },
			["Kohhan|nightslayer"] = { 6, 6, -31, 144 },
			["Triyl|nightslayer"] = { 6, 6, -31, 151 },
			["Gzlol|dreamscythe"] = { 2, 9, -38, 160 },
			["Swiftys|dreamscythe"] = { 2, 9, -59, 160 },
			["Cornyxd|nightslayer"] = { 0, 3, -33, 160 },
			["Ynform|nightslayer"] = { 0, 3, -33, 160 },
			["Peppinö|dreamscythe"] = { 0, 1, -9, 160 },
			["Rosoma|dreamscythe"] = { 0, 1, -9, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 14, 1, 76, 150 },
			["Yodead|nightslayer"] = { 14, 1, 80, 154 },
			["Magechamp|nightslayer"] = { 8, 5, 21, 18 },
			["Kohhan|nightslayer"] = { 6, 6, -31, 144 },
			["Triyl|nightslayer"] = { 6, 6, -31, 151 },
			["Gzlol|dreamscythe"] = { 2, 9, -38, 160 },
			["Swiftys|dreamscythe"] = { 2, 9, -59, 160 },
			["Cornyxd|nightslayer"] = { 0, 3, -33, 160 },
			["Ynform|nightslayer"] = { 0, 3, -33, 160 },
			["Peppinö|dreamscythe"] = { 0, 1, -9, 160 },
			["Rosoma|dreamscythe"] = { 0, 1, -9, 160 },
		},
	},
}

