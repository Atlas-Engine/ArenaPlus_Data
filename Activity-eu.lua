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
	built = 1797004829,
	builtText = "2026-12-11 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 3 },
			["Sangore|auberdine"] = { 0, 2, -5, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 3 },
			["Sangore|auberdine"] = { 0, 2, -5, 56 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 154 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 126 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 155 },
			["Kream|shekzeer"] = { 2, 1, 192, 107 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 155 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 3 },
			["Sangore|auberdine"] = { 0, 2, -5, 56 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 154 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 126 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 155 },
			["Kream|shekzeer"] = { 2, 1, 192, 107 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 155 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 3 },
			["Sangore|auberdine"] = { 0, 2, -5, 56 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 154 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 126 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 155 },
			["Kream|shekzeer"] = { 2, 1, 192, 107 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 155 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 907 },
			["Betix|shekzeer"] = { 14, 18, 96, 929 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 881 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 880 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 882 },
			["Momeny|norushen"] = { 7, 12, 38, 971 },
			["Zerback|norushen"] = { 7, 12, 23, 971 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 1088 },
			["Savexx|shekzeer"] = { 8, 8, 0, 958 },
			["Gavno|shekzeer"] = { 11, 4, 4, 878 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 1108 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 1084 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 1075 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 1040 },
			["Karnex|shekzeer"] = { 5, 5, -4, 1007 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 985 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1217 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1216 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 1123 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 3 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 1155 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 1155 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 1356 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 1040 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 1118 },
			["Kream|shekzeer"] = { 3, 1, 35, 1007 },
			["Seera|shekzeer"] = { 2, 2, 5, 1228 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 1356 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1257 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1248 },
			["Hapless|everlook"] = { 2, 1, 11, 1296 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 1007 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 1007 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1282 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 1098 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1295 },
			["Sangore|auberdine"] = { 0, 2, -5, 56 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1254 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 827 },
			["Filmar|shekzeer"] = { 0, 1, 0, 1007 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 154 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 126 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 155 },
			["Kream|shekzeer"] = { 2, 1, 192, 107 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 155 },
		},
	},
}

