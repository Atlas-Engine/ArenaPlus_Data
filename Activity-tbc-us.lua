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
	built = 1797749913,
	builtText = "2026-12-20 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 4, 34, 40 },
			["Yodead|nightslayer"] = { 11, 4, 16, 40 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 4, 34, 40 },
			["Yodead|nightslayer"] = { 11, 4, 16, 40 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 40 },
			["Albinotrans|nightslayer"] = { 2, 3, -57, 177 },
			["Cyaidiot|nightslayer"] = { 2, 3, -46, 167 },
			["Doobmaxtwo|nightslayer"] = { 1, 0, 10, 85 },
			["Triylz|nightslayer"] = { 1, 0, 10, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 23, 11, 28, 40 },
			["Yodead|nightslayer"] = { 22, 11, -50, 40 },
			["Gzlol|dreamscythe"] = { 7, 8, -18, 220 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 40 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 196 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 177 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 167 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 85 },
			["Triylz|nightslayer"] = { 5, 1, 2, 85 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 197 },
			["Swiftys|dreamscythe"] = { 2, 1, -3, 259 },
			["Ynform|nightslayer"] = { 2, 1, 0, 252 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 220 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 23, 11, 28, 40 },
			["Yodead|nightslayer"] = { 23, 11, -46, 40 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 220 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 40 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 196 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 177 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 167 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 85 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 259 },
			["Triylz|nightslayer"] = { 5, 1, 2, 85 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 197 },
			["Ynform|nightslayer"] = { 2, 1, 0, 252 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 464 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 220 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 220 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Yodead|nightslayer"] = { 30, 11, -29, 40 },
			["Morepower|nightslayer"] = { 23, 11, 28, 40 },
			["Gzlol|dreamscythe"] = { 10, 15, -35, 220 },
			["Palapapa|nightslayer"] = { 10, 0, 18, 1383 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 40 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 196 },
			["Himora|nightslayer"] = { 4, 3, 6, 1300 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 177 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 167 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 85 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 259 },
			["Triylz|nightslayer"] = { 5, 1, 2, 85 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 197 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1426 },
			["Ynform|nightslayer"] = { 2, 1, 0, 252 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 464 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 220 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 220 },
		},
	},
}

