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
	built = 1797559113,
	builtText = "2026-12-17 08:58 PM",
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
			["Gzlol|dreamscythe"] = { 11, 13, 5, 1180 },
			["Yodead|nightslayer"] = { 16, 1, 90, 1180 },
			["Morepower|nightslayer"] = { 14, 1, 76, 1350 },
			["Magechamp|nightslayer"] = { 8, 5, 21, 1218 },
			["Ryanin|dreamscythe"] = { 9, 4, 17, 1205 },
			["Kohhan|nightslayer"] = { 6, 6, -31, 1344 },
			["Triyl|nightslayer"] = { 6, 6, -31, 1351 },
			["Swiftys|dreamscythe"] = { 2, 9, -59, 1360 },
			["Cornyxd|nightslayer"] = { 0, 3, -33, 1360 },
			["Ynform|nightslayer"] = { 0, 3, -33, 1360 },
			["Palapapa|nightslayer"] = { 2, 0, 8, 1180 },
			["Peppinö|dreamscythe"] = { 0, 1, -9, 1360 },
			["Rosoma|dreamscythe"] = { 0, 1, -9, 1360 },
		},
	},
}

