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
	built = 1797001230,
	builtText = "2026-12-11 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Kream|shekzeer"] = { 2, 1, 192, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 94 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 66 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 95 },
			["Kream|shekzeer"] = { 2, 1, 192, 48 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 95 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 94 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 66 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 95 },
			["Kream|shekzeer"] = { 2, 1, 192, 48 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 95 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 94 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 66 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 95 },
			["Kream|shekzeer"] = { 2, 1, 192, 48 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 95 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 847 },
			["Betix|shekzeer"] = { 14, 18, 96, 869 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 821 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 820 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 822 },
			["Momeny|norushen"] = { 7, 12, 38, 911 },
			["Zerback|norushen"] = { 7, 12, 23, 911 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 1028 },
			["Savexx|shekzeer"] = { 8, 8, 0, 898 },
			["Gavno|shekzeer"] = { 11, 4, 4, 818 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 1048 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 1024 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 1015 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 980 },
			["Karnex|shekzeer"] = { 5, 5, -4, 948 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 925 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1157 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1156 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 1063 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 1095 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 1095 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 1296 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 980 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 1058 },
			["Kream|shekzeer"] = { 3, 1, 35, 948 },
			["Seera|shekzeer"] = { 2, 2, 5, 1169 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 1296 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1197 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1188 },
			["Hapless|everlook"] = { 2, 1, 11, 1236 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 948 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 948 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1222 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 1038 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1235 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1194 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 1403 },
			["Cavernicola|garalon"] = { 1, 0, 11, 1406 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 768 },
			["Filmar|shekzeer"] = { 0, 1, 0, 948 },
			["Sangore|auberdine"] = { 0, 1, -6, 1417 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 94 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 66 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 95 },
			["Kream|shekzeer"] = { 2, 1, 192, 48 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 95 },
		},
	},
}

