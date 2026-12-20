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
	built = 1797724713,
	builtText = "2026-12-19 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 2, 0, 8, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 2, 0, 8, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 2, 0, 8, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 2, 0, 8, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 1178 },
			["Yodead|nightslayer"] = { 18, 9, -40, 964 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 1023 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 1022 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 1078 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 1078 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 1174 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 1198 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 1200 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 1173 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 1167 },
			["Triylz|nightslayer"] = { 13, 4, 4, 1166 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 880 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 963 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 1176 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 1269 },
			["Triyl|nightslayer"] = { 2, 7, -64, 1274 },
			["Himora|nightslayer"] = { 4, 3, 6, 880 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 1096 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1006 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 1377 },
			["Tycat|nightslayer"] = { 3, 0, 3, 1390 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 1240 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 44 },
			["Kamí|nightslayer"] = { 0, 1, -22, 1356 },
		},
	},
}

