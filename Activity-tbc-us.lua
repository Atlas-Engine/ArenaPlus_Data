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
	built = 1796363913,
	builtText = "2026-12-04 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Yodead|nightslayer"] = { 3, 10, -62, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Yodead|nightslayer"] = { 3, 10, -62, 40 },
			["Coneily|nightslayer"] = { 3, 3, 9, 142 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 160 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 142 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Yodead|nightslayer"] = { 3, 10, -62, 40 },
			["Coneily|nightslayer"] = { 3, 3, 9, 142 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 160 },
			["Ryanin|dreamscythe"] = { 6, 0, 27, 191 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 142 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Yodead|nightslayer"] = { 3, 10, -62, 40 },
			["Ryanin|dreamscythe"] = { 7, 0, 32, 191 },
			["Coneily|nightslayer"] = { 3, 3, 9, 142 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 160 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 142 },
			["Gzlol|dreamscythe"] = { 1, 0, 6, 520 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Yodead|nightslayer"] = { 3, 10, -62, 40 },
			["Ryanin|dreamscythe"] = { 7, 0, 32, 191 },
			["Coneily|nightslayer"] = { 3, 3, 9, 142 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 160 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 142 },
			["Gzlol|dreamscythe"] = { 1, 0, 6, 520 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 160 },
		},
	},
}

