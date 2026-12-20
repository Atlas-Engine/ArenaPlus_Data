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
	built = 1797739112,
	builtText = "2026-12-19 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 40 },
			["Yodead|nightslayer"] = { 11, 7, -66, 40 },
			["Gzlol|dreamscythe"] = { 7, 8, -18, 40 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 44 },
			["Cornyxd|nightslayer"] = { 1, 3, -16, 16 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 17 },
			["Albinotrans|nightslayer"] = { 1, 0, 3, 40 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 40 },
			["Cyaidiot|nightslayer"] = { 1, 0, 4, 40 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 40 },
			["Yodead|nightslayer"] = { 11, 7, -66, 40 },
			["Gzlol|dreamscythe"] = { 7, 8, -18, 40 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 16 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 44 },
			["Triylz|nightslayer"] = { 4, 1, -8, 91 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 17 },
			["Swiftys|dreamscythe"] = { 2, 1, -3, 79 },
			["Ynform|nightslayer"] = { 2, 1, 0, 72 },
			["Albinotrans|nightslayer"] = { 1, 0, 3, 40 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 40 },
			["Cyaidiot|nightslayer"] = { 1, 0, 4, 40 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 40 },
			["Yodead|nightslayer"] = { 12, 7, -62, 40 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 40 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 16 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 79 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 44 },
			["Triylz|nightslayer"] = { 4, 1, -8, 91 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 17 },
			["Ynform|nightslayer"] = { 2, 1, 0, 72 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 284 },
			["Albinotrans|nightslayer"] = { 1, 0, 3, 40 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 40 },
			["Cyaidiot|nightslayer"] = { 1, 0, 4, 40 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 40 },
			["Yodead|nightslayer"] = { 12, 7, -62, 40 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 40 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 16 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 79 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 44 },
			["Triylz|nightslayer"] = { 4, 1, -8, 91 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 17 },
			["Ynform|nightslayer"] = { 2, 1, 0, 72 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 284 },
			["Albinotrans|nightslayer"] = { 1, 0, 3, 40 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 40 },
			["Cyaidiot|nightslayer"] = { 1, 0, 4, 40 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 20, -57, 40 },
			["Yodead|nightslayer"] = { 24, 7, -22, 40 },
			["Morepower|nightslayer"] = { 16, 11, -31, 40 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 1263 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 1262 },
			["Doobmaxtwo|nightslayer"] = { 11, 4, -7, 44 },
			["Triylz|nightslayer"] = { 11, 4, -37, 91 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 1318 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 1318 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 1203 },
			["Xpectdeath|nightslayer"] = { 4, 4, -43, 1416 },
			["Cokeey|nightslayer"] = { 2, 5, -6, 1413 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 16 },
			["Dmlol|nightslayer"] = { 2, 5, 6, 1414 },
			["Himora|nightslayer"] = { 4, 3, 6, 1120 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 79 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 1336 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 17 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1246 },
			["Ynform|nightslayer"] = { 2, 1, 0, 72 },
			["Peacemanx|nightslayer"] = { 2, 0, 13, 1438 },
			["Rmbrain|nightslayer"] = { 2, 0, 15, 1440 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 284 },
			["Albinotrans|nightslayer"] = { 1, 0, 3, 40 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 40 },
			["Cyaidiot|nightslayer"] = { 1, 0, 4, 40 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
}

