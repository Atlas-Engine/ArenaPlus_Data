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
	built = 1797757113,
	builtText = "2026-12-20 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 16, 4, 61, 87 },
			["Yodead|nightslayer"] = { 16, 4, 38, 87 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 160 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 71 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 157 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 11, 55, 87 },
			["Yodead|nightslayer"] = { 27, 11, -28, 87 },
			["Gzlol|dreamscythe"] = { 7, 8, -18, 340 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 160 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 297 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 287 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 205 },
			["Cornyxd|nightslayer"] = { 1, 3, -16, 316 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 71 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 317 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 157 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 340 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 340 },
			["Triylz|nightslayer"] = { 1, 0, 10, 205 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 11, 55, 87 },
			["Yodead|nightslayer"] = { 28, 11, -24, 87 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 340 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 160 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 316 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 297 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 287 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 205 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 379 },
			["Triylz|nightslayer"] = { 5, 1, 2, 205 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 71 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 317 },
			["Ynform|nightslayer"] = { 2, 1, 0, 372 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 584 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 157 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 340 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 340 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 11, 55, 87 },
			["Yodead|nightslayer"] = { 28, 11, -24, 87 },
			["Gzlol|dreamscythe"] = { 10, 15, -35, 340 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 160 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 316 },
			["Himora|nightslayer"] = { 4, 3, 6, 1420 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 297 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 287 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 205 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 379 },
			["Triylz|nightslayer"] = { 5, 1, 2, 205 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 71 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 317 },
			["Ynform|nightslayer"] = { 2, 1, 0, 372 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 584 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 157 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 340 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 340 },
		},
	},
}

