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
	built = 1797746314,
	builtText = "2026-12-20 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 1, 0, 10, 25 },
			["Triylz|nightslayer"] = { 1, 0, 10, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 160 },
			["Yodead|nightslayer"] = { 11, 7, -66, 160 },
			["Gzlol|dreamscythe"] = { 7, 8, -18, 160 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 117 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 107 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 25 },
			["Cornyxd|nightslayer"] = { 1, 3, -16, 136 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 137 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 160 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 160 },
			["Triylz|nightslayer"] = { 1, 0, 10, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 160 },
			["Yodead|nightslayer"] = { 12, 7, -62, 160 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 160 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 136 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 117 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 107 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 25 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 199 },
			["Triylz|nightslayer"] = { 5, 1, 2, 25 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 137 },
			["Ynform|nightslayer"] = { 2, 1, 0, 192 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 160 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 160 },
			["Yodead|nightslayer"] = { 12, 7, -62, 160 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 160 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 136 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 117 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 107 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 25 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 199 },
			["Triylz|nightslayer"] = { 5, 1, 2, 25 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 137 },
			["Ynform|nightslayer"] = { 2, 1, 0, 192 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 404 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 160 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 20, -57, 160 },
			["Yodead|nightslayer"] = { 24, 7, -22, 160 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 1383 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 1382 },
			["Morepower|nightslayer"] = { 12, 7, -6, 160 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 1438 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 1438 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 1323 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 136 },
			["Himora|nightslayer"] = { 4, 3, 6, 1240 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 117 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 107 },
			["Doobmaxtwo|nightslayer"] = { 5, 1, 21, 25 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 199 },
			["Triylz|nightslayer"] = { 5, 1, 2, 25 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 137 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1366 },
			["Ynform|nightslayer"] = { 2, 1, 0, 192 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 404 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 160 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 160 },
		},
	},
}

