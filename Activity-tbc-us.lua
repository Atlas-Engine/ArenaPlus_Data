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
	built = 1797735511,
	builtText = "2026-12-19 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Triylz|nightslayer"] = { 4, 1, -8, 31 },
			["Cornyxd|nightslayer"] = { 2, 1, 0, 12 },
			["Swiftys|dreamscythe"] = { 2, 1, -3, 19 },
			["Ynform|nightslayer"] = { 2, 1, 0, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 3, 3, -16, 19 },
			["Triylz|nightslayer"] = { 4, 1, -8, 31 },
			["Cornyxd|nightslayer"] = { 2, 1, 0, 12 },
			["Ynform|nightslayer"] = { 2, 1, 0, 12 },
			["Gzlol|dreamscythe"] = { 2, 0, 12, 160 },
			["Yodead|nightslayer"] = { 1, 0, 4, 146 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 3, 3, -16, 19 },
			["Triylz|nightslayer"] = { 4, 1, -8, 31 },
			["Cornyxd|nightslayer"] = { 2, 1, 0, 12 },
			["Ynform|nightslayer"] = { 2, 1, 0, 12 },
			["Gzlol|dreamscythe"] = { 2, 0, 12, 160 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 224 },
			["Yodead|nightslayer"] = { 1, 0, 4, 146 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 3, 3, -16, 19 },
			["Triylz|nightslayer"] = { 4, 1, -8, 31 },
			["Cornyxd|nightslayer"] = { 2, 1, 0, 12 },
			["Ynform|nightslayer"] = { 2, 1, 0, 12 },
			["Gzlol|dreamscythe"] = { 2, 0, 12, 160 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 224 },
			["Yodead|nightslayer"] = { 1, 0, 4, 146 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 1358 },
			["Yodead|nightslayer"] = { 19, 9, -36, 146 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 1203 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 1202 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 1258 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 1258 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 1354 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 1378 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 1380 },
			["Triylz|nightslayer"] = { 17, 5, -4, 31 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 1353 },
			["Gzlol|dreamscythe"] = { 6, 12, -39, 160 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 1347 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 1143 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 1356 },
			["Himora|nightslayer"] = { 4, 3, 6, 1060 },
			["Swiftys|dreamscythe"] = { 3, 3, -16, 19 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 1276 },
			["Cornyxd|nightslayer"] = { 2, 1, 0, 12 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1186 },
			["Ynform|nightslayer"] = { 2, 1, 0, 12 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 1420 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 224 },
		},
	},
}

