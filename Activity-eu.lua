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
	built = 1797012023,
	builtText = "2026-12-11 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Seera|shekzeer"] = { 5, 4, 11, 16 },
			["Sharral|norushen"] = { 5, 4, 9, 20 },
			["Ceendare|auberdine"] = { 0, 8, -10, 50 },
			["Прокнула|flamegor"] = { 8, 0, 29, 47 },
			["Lemurians|garalon"] = { 1, 4, -26, 22 },
			["Камбрес|flamegor"] = { 4, 1, 50, 47 },
			["Ягаа|flamegor"] = { 4, 1, 50, 47 },
			["Хишнык|flamegor"] = { 2, 1, 20, 47 },
			["Ябо|flamegor"] = { 2, 1, 20, 47 },
			["Sangore|auberdine"] = { 0, 2, -6, 47 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 47 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Seera|shekzeer"] = { 5, 4, 11, 16 },
			["Sharral|norushen"] = { 5, 4, 9, 20 },
			["Ceendare|auberdine"] = { 0, 8, -10, 50 },
			["Прокнула|flamegor"] = { 8, 0, 29, 47 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 123 },
			["Lemurians|garalon"] = { 1, 4, -26, 22 },
			["Камбрес|flamegor"] = { 4, 1, 50, 47 },
			["Ягаа|flamegor"] = { 4, 1, 50, 47 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 62 },
			["Sangore|auberdine"] = { 0, 4, -11, 47 },
			["Ябо|flamegor"] = { 2, 2, 20, 47 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 65 },
			["Хишнык|flamegor"] = { 2, 1, 20, 47 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 47 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Seera|shekzeer"] = { 5, 4, 11, 16 },
			["Sharral|norushen"] = { 5, 4, 9, 20 },
			["Ceendare|auberdine"] = { 0, 8, -10, 50 },
			["Прокнула|flamegor"] = { 8, 0, 29, 47 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 123 },
			["Lemurians|garalon"] = { 1, 4, -26, 22 },
			["Камбрес|flamegor"] = { 4, 1, 50, 47 },
			["Ягаа|flamegor"] = { 4, 1, 50, 47 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 62 },
			["Sangore|auberdine"] = { 0, 4, -11, 47 },
			["Ябо|flamegor"] = { 2, 2, 20, 47 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 65 },
			["Хишнык|flamegor"] = { 2, 1, 20, 47 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 47 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 274 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 246 },
			["Kream|shekzeer"] = { 2, 2, 192, 47 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 275 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 275 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Seera|shekzeer"] = { 5, 4, 11, 16 },
			["Sharral|norushen"] = { 5, 4, 9, 20 },
			["Ceendare|auberdine"] = { 0, 8, -10, 50 },
			["Прокнула|flamegor"] = { 8, 0, 29, 47 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 123 },
			["Lemurians|garalon"] = { 1, 4, -26, 22 },
			["Камбрес|flamegor"] = { 4, 1, 50, 47 },
			["Ягаа|flamegor"] = { 4, 1, 50, 47 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 62 },
			["Sangore|auberdine"] = { 0, 4, -11, 47 },
			["Ябо|flamegor"] = { 2, 2, 20, 47 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 65 },
			["Хишнык|flamegor"] = { 2, 1, 20, 47 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 47 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 274 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 246 },
			["Kream|shekzeer"] = { 2, 2, 192, 47 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 275 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 275 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 1027 },
			["Betix|shekzeer"] = { 14, 18, 96, 1049 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 1001 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 1000 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 1002 },
			["Momeny|norushen"] = { 7, 12, 38, 1091 },
			["Zerback|norushen"] = { 7, 12, 23, 1091 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 1208 },
			["Savexx|shekzeer"] = { 8, 8, 0, 1078 },
			["Gavno|shekzeer"] = { 11, 4, 4, 998 },
			["Seera|shekzeer"] = { 7, 6, 16, 16 },
			["Angrycubanx|shekzeer"] = { 9, 2, 21, 62 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 1195 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 1160 },
			["Karnex|shekzeer"] = { 5, 5, -4, 1127 },
			["Qwanya|shekzeer"] = { 8, 2, 30, 65 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 1105 },
			["Sharral|norushen"] = { 5, 4, 9, 20 },
			["Ceendare|auberdine"] = { 0, 8, -10, 50 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1337 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1336 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 1243 },
			["Прокнула|flamegor"] = { 8, 0, 29, 47 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 123 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 1275 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 1275 },
			["Lemurians|garalon"] = { 1, 4, -26, 22 },
			["Камбрес|flamegor"] = { 4, 1, 50, 47 },
			["Ягаа|flamegor"] = { 4, 1, 50, 47 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 1159 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 1238 },
			["Kream|shekzeer"] = { 3, 1, 35, 1127 },
			["Sangore|auberdine"] = { 0, 4, -11, 47 },
			["Ябо|flamegor"] = { 2, 2, 20, 47 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1376 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1368 },
			["Hapless|everlook"] = { 2, 1, 11, 1415 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 1127 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 1127 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1402 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 1218 },
			["Хишнык|flamegor"] = { 2, 1, 20, 47 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1415 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1373 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 47 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 947 },
			["Filmar|shekzeer"] = { 0, 1, 0, 1127 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 274 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 246 },
			["Kream|shekzeer"] = { 2, 2, 192, 47 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 275 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 275 },
		},
	},
}

