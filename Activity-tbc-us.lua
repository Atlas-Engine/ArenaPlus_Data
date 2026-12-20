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
	built = 1797742710,
	builtText = "2026-12-19 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Albinotrans|nightslayer"] = { 2, 3, -57, 57 },
			["Cyaidiot|nightslayer"] = { 2, 3, -46, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 100 },
			["Yodead|nightslayer"] = { 11, 7, -66, 100 },
			["Gzlol|dreamscythe"] = { 7, 8, -18, 100 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 76 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 57 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 47 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 104 },
			["Triylz|nightslayer"] = { 4, 1, -8, 151 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 77 },
			["Swiftys|dreamscythe"] = { 2, 1, -3, 139 },
			["Ynform|nightslayer"] = { 2, 1, 0, 132 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 100 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 100 },
			["Yodead|nightslayer"] = { 12, 7, -62, 100 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 100 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 76 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 57 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 47 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 139 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 104 },
			["Triylz|nightslayer"] = { 4, 1, -8, 151 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 77 },
			["Ynform|nightslayer"] = { 2, 1, 0, 132 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 344 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 100 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 12, 7, -6, 100 },
			["Yodead|nightslayer"] = { 12, 7, -62, 100 },
			["Gzlol|dreamscythe"] = { 9, 8, -6, 100 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 76 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 57 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 47 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 139 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 104 },
			["Triylz|nightslayer"] = { 4, 1, -8, 151 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 77 },
			["Ynform|nightslayer"] = { 2, 1, 0, 132 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 344 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 100 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 20, -57, 100 },
			["Yodead|nightslayer"] = { 24, 7, -22, 100 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 1323 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 1322 },
			["Morepower|nightslayer"] = { 12, 7, -6, 100 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 1378 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 1378 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 1263 },
			["Cornyxd|nightslayer"] = { 3, 4, -16, 76 },
			["Himora|nightslayer"] = { 4, 3, 6, 1180 },
			["Albinotrans|nightslayer"] = { 3, 3, -54, 57 },
			["Cyaidiot|nightslayer"] = { 3, 3, -42, 47 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 139 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 1396 },
			["Doobmaxtwo|nightslayer"] = { 4, 1, 11, 104 },
			["Triylz|nightslayer"] = { 4, 1, -8, 151 },
			["Dragoonii|nightslayer"] = { 1, 3, -12, 77 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1306 },
			["Ynform|nightslayer"] = { 2, 1, 0, 132 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 344 },
			["Cultxo|nightslayer"] = { 1, 0, 5, 100 },
			["Snoozin|nightslayer"] = { 1, 0, 5, 100 },
		},
	},
}

