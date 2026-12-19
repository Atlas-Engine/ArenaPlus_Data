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
	built = 1797710312,
	builtText = "2026-12-19 02:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -29, 640 },
			["Himora|nightslayer"] = { 4, 3, 6, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 938 },
			["Yodead|nightslayer"] = { 18, 9, -40, 724 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 783 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 782 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 838 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 838 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 934 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 958 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 960 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 933 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 927 },
			["Triylz|nightslayer"] = { 13, 4, 4, 926 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 640 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 723 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 936 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 1029 },
			["Triyl|nightslayer"] = { 2, 7, -64, 1034 },
			["Himora|nightslayer"] = { 4, 3, 6, 640 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 856 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 766 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 1137 },
			["Tycat|nightslayer"] = { 3, 0, 3, 1150 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 1000 },
			["Kamí|nightslayer"] = { 0, 1, -22, 1116 },
		},
	},
}

