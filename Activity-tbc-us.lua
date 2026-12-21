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
	built = 1797814714,
	builtText = "2026-12-20 07:58 PM",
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
			["Morepower|nightslayer"] = { 28, 11, 55, 1047 },
			["Yodead|nightslayer"] = { 27, 11, -28, 1047 },
			["Gzlol|dreamscythe"] = { 7, 12, -39, 940 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 1120 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 1276 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 1257 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 1247 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 1165 },
			["Triylz|nightslayer"] = { 5, 1, 2, 1165 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 1031 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 1277 },
			["Swiftys|dreamscythe"] = { 2, 1, -3, 1339 },
			["Ynform|nightslayer"] = { 2, 1, 0, 1332 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 1117 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 1300 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 1300 },
		},
	},
}

