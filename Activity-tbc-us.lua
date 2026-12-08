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
	built = 1796698712,
	builtText = "2026-12-07 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gnaw|nightslayer"] = { 2, 0, 0, 27 },
			["Yodead|nightslayer"] = { 2, 0, 6, 25 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 10, -63, 160 },
			["Ryanin|dreamscythe"] = { 8, 0, 19, 130 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 27 },
			["Yodead|nightslayer"] = { 2, 0, 6, 25 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 35 },
			["Triyl|nightslayer"] = { 1, 0, 2, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 10, -63, 160 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 130 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 27 },
			["Yodead|nightslayer"] = { 2, 0, 6, 25 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 35 },
			["Triyl|nightslayer"] = { 1, 0, 2, 77 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 10, -63, 160 },
			["Ryanin|dreamscythe"] = { 10, 0, 28, 130 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 27 },
			["Yodead|nightslayer"] = { 2, 0, 6, 25 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 35 },
			["Triyl|nightslayer"] = { 1, 0, 2, 77 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 13, -46, 160 },
			["Ryanin|dreamscythe"] = { 18, 6, 13, 130 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 1346 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 1346 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 1240 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 1321 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 1321 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 1240 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 27 },
			["Yodead|nightslayer"] = { 2, 0, 6, 25 },
			["Kohhan|nightslayer"] = { 1, 0, 2, 35 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 1240 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 1240 },
			["Triyl|nightslayer"] = { 1, 0, 2, 77 },
		},
	},
}

