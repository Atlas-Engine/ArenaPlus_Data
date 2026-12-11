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
	built = 1797015627,
	builtText = "2026-12-11 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 2, 3, -4, 21 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 43 },
			["Lemurians|garalon"] = { 1, 3, -4, 50 },
			["Савона|flamegor"] = { 1, 3, -21, 35 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 34 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lemurians|garalon"] = { 2, 7, -30, 50 },
			["Seera|shekzeer"] = { 5, 4, 11, 76 },
			["Sharral|norushen"] = { 5, 4, 9, 80 },
			["Ceendare|auberdine"] = { 0, 8, -10, 110 },
			["Прокнула|flamegor"] = { 8, 0, 29, 107 },
			["Ineo|shekzeer"] = { 2, 3, -4, 21 },
			["Камбрес|flamegor"] = { 4, 1, 50, 107 },
			["Ягаа|flamegor"] = { 4, 1, 50, 107 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 122 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 43 },
			["Савона|flamegor"] = { 1, 3, -21, 35 },
			["Ябо|flamegor"] = { 2, 2, 20, 107 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 125 },
			["Хишнык|flamegor"] = { 2, 1, 20, 107 },
			["Sangore|auberdine"] = { 0, 2, -6, 107 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 107 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 34 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 34 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lemurians|garalon"] = { 2, 7, -30, 50 },
			["Seera|shekzeer"] = { 5, 4, 11, 76 },
			["Sharral|norushen"] = { 5, 4, 9, 80 },
			["Ceendare|auberdine"] = { 0, 8, -10, 110 },
			["Прокнула|flamegor"] = { 8, 0, 29, 107 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 183 },
			["Ineo|shekzeer"] = { 2, 3, -4, 21 },
			["Камбрес|flamegor"] = { 4, 1, 50, 107 },
			["Ягаа|flamegor"] = { 4, 1, 50, 107 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 122 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 43 },
			["Sangore|auberdine"] = { 0, 4, -11, 107 },
			["Савона|flamegor"] = { 1, 3, -21, 35 },
			["Ябо|flamegor"] = { 2, 2, 20, 107 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 125 },
			["Хишнык|flamegor"] = { 2, 1, 20, 107 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 107 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 34 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 34 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 334 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 306 },
			["Kream|shekzeer"] = { 2, 2, 192, 107 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 335 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 335 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lemurians|garalon"] = { 2, 7, -30, 50 },
			["Seera|shekzeer"] = { 5, 4, 11, 76 },
			["Sharral|norushen"] = { 5, 4, 9, 80 },
			["Ceendare|auberdine"] = { 0, 8, -10, 110 },
			["Прокнула|flamegor"] = { 8, 0, 29, 107 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 183 },
			["Ineo|shekzeer"] = { 2, 3, -4, 21 },
			["Камбрес|flamegor"] = { 4, 1, 50, 107 },
			["Ягаа|flamegor"] = { 4, 1, 50, 107 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 122 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 43 },
			["Sangore|auberdine"] = { 0, 4, -11, 107 },
			["Савона|flamegor"] = { 1, 3, -21, 35 },
			["Ябо|flamegor"] = { 2, 2, 20, 107 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 125 },
			["Хишнык|flamegor"] = { 2, 1, 20, 107 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 107 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 34 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 34 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 334 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 306 },
			["Kream|shekzeer"] = { 2, 2, 192, 107 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 335 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 335 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 24, 73, 1087 },
			["Betix|shekzeer"] = { 14, 18, 96, 1109 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 1061 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 1060 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 1062 },
			["Momeny|norushen"] = { 7, 12, 38, 1151 },
			["Zerback|norushen"] = { 7, 12, 23, 1151 },
			["Savexx|shekzeer"] = { 8, 8, 0, 1138 },
			["Brazqrx|shekzeer"] = { 7, 8, 9, 1268 },
			["Gavno|shekzeer"] = { 11, 4, 4, 1058 },
			["Seera|shekzeer"] = { 7, 6, 16, 76 },
			["Angrycubanx|shekzeer"] = { 9, 2, 21, 122 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 1255 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 1220 },
			["Karnex|shekzeer"] = { 5, 5, -4, 1187 },
			["Qwanya|shekzeer"] = { 8, 2, 30, 125 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 1165 },
			["Lemurians|garalon"] = { 2, 7, -30, 50 },
			["Sharral|norushen"] = { 5, 4, 9, 80 },
			["Ceendare|auberdine"] = { 0, 8, -10, 110 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1397 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1396 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 1303 },
			["Прокнула|flamegor"] = { 8, 0, 29, 107 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 183 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 1335 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 1335 },
			["Ineo|shekzeer"] = { 2, 3, -4, 21 },
			["Камбрес|flamegor"] = { 4, 1, 50, 107 },
			["Ягаа|flamegor"] = { 4, 1, 50, 107 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 43 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 1219 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 1298 },
			["Kream|shekzeer"] = { 3, 1, 35, 1187 },
			["Sangore|auberdine"] = { 0, 4, -11, 107 },
			["Савона|flamegor"] = { 1, 3, -21, 35 },
			["Ябо|flamegor"] = { 2, 2, 20, 107 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1437 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1428 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 1187 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 1187 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 1278 },
			["Хишнык|flamegor"] = { 2, 1, 20, 107 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1434 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 107 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 1007 },
			["Filmar|shekzeer"] = { 0, 1, 0, 1187 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 34 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 34 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 334 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 306 },
			["Kream|shekzeer"] = { 2, 2, 192, 107 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 335 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 335 },
		},
	},
}

