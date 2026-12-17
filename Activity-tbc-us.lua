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
	built = 1797530313,
	builtText = "2026-12-17 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 4, 43, 700 },
			["Palapapa|nightslayer"] = { 2, 0, 8, 700 },
			["Yodead|nightslayer"] = { 2, 0, 10, 700 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 11, 13, 5, 700 },
			["Yodead|nightslayer"] = { 16, 1, 90, 700 },
			["Morepower|nightslayer"] = { 14, 1, 76, 870 },
			["Magechamp|nightslayer"] = { 8, 5, 21, 738 },
			["Ryanin|dreamscythe"] = { 9, 4, 17, 725 },
			["Kohhan|nightslayer"] = { 6, 6, -31, 864 },
			["Triyl|nightslayer"] = { 6, 6, -31, 871 },
			["Swiftys|dreamscythe"] = { 2, 9, -59, 880 },
			["Cornyxd|nightslayer"] = { 0, 3, -33, 880 },
			["Ynform|nightslayer"] = { 0, 3, -33, 880 },
			["Palapapa|nightslayer"] = { 2, 0, 8, 700 },
			["Peppinö|dreamscythe"] = { 0, 1, -9, 880 },
			["Rosoma|dreamscythe"] = { 0, 1, -9, 880 },
		},
	},
}

