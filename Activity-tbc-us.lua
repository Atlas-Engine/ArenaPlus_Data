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
	built = 1796975911,
	builtText = "2026-12-11 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 1, 0, 1, 333 },
			["Yodead|nightslayer"] = { 1, 0, 1, 343 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 333 },
			["Yodead|nightslayer"] = { 11, 1, 16, 343 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 411 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 459 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 591 },
			["Triylz|nightslayer"] = { 1, 0, 2, 591 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 333 },
			["Yodead|nightslayer"] = { 11, 1, 16, 343 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 411 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 459 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 1311 },
			["Execuite|nightslayer"] = { 2, 0, 12, 1311 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 1311 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 591 },
			["Triylz|nightslayer"] = { 1, 0, 2, 591 },
		},
	},
}

