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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796994024,
	builtText = "2026-12-11 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 701 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 700 },
			["Gavno|shekzeer"] = { 8, 4, -7, 698 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 702 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 727 },
			["Betix|shekzeer"] = { 14, 18, 96, 749 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 701 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 700 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 702 },
			["Momeny|norushen"] = { 7, 12, 38, 791 },
			["Zerback|norushen"] = { 7, 12, 23, 791 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 908 },
			["Savexx|shekzeer"] = { 8, 8, 0, 778 },
			["Gavno|shekzeer"] = { 11, 4, 4, 698 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 928 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 903 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 895 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 860 },
			["Karnex|shekzeer"] = { 5, 5, -4, 827 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 805 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1037 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1036 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 943 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 975 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 975 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 1176 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 859 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 938 },
			["Kream|shekzeer"] = { 3, 1, 35, 827 },
			["Seera|shekzeer"] = { 2, 2, 5, 1048 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 1176 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1077 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1068 },
			["Hapless|everlook"] = { 2, 1, 11, 1115 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 827 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 827 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1102 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 918 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1115 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1073 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 1283 },
			["Cavernicola|garalon"] = { 1, 0, 11, 1286 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 647 },
			["Filmar|shekzeer"] = { 0, 1, 0, 827 },
			["Sangore|auberdine"] = { 0, 1, -6, 1297 },
		},
	},
}

