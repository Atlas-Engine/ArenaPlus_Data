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
	built = 1797728314,
	builtText = "2026-12-19 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 2, 0, 12, 40 },
			["Yodead|nightslayer"] = { 1, 0, 4, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 2, 0, 12, 40 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 104 },
			["Yodead|nightslayer"] = { 1, 0, 4, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 2, 0, 12, 40 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 104 },
			["Yodead|nightslayer"] = { 1, 0, 4, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 2, 0, 12, 40 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 104 },
			["Yodead|nightslayer"] = { 1, 0, 4, 26 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 1238 },
			["Yodead|nightslayer"] = { 19, 9, -36, 26 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 1083 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 1082 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 1138 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 1138 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 1234 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 1258 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 1260 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 1233 },
			["Gzlol|dreamscythe"] = { 6, 12, -39, 40 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 1227 },
			["Triylz|nightslayer"] = { 13, 4, 4, 1226 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 1023 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 1236 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 1329 },
			["Triyl|nightslayer"] = { 2, 7, -64, 1334 },
			["Himora|nightslayer"] = { 4, 3, 6, 940 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 1156 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 1066 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 1300 },
			["Ryanin|dreamscythe"] = { 2, 0, 8, 104 },
			["Fannypacker|nightslayer"] = { 1, 0, 1, 1437 },
			["Kamí|nightslayer"] = { 0, 1, -22, 1416 },
		},
	},
}

