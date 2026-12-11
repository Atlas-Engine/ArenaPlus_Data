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
	built = 1797008425,
	builtText = "2026-12-11 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 2 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 5 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 63 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 2 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 5 },
			["Sangore|auberdine"] = { 0, 2, -5, 116 },
		},
		[2] = {
			["Kream|shekzeer"] = { 2, 1, 192, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 63 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 2 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 5 },
			["Sangore|auberdine"] = { 0, 2, -5, 116 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 214 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 186 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 215 },
			["Kream|shekzeer"] = { 2, 1, 192, 167 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 215 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 8, 0, 32, 63 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 2 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 5 },
			["Sangore|auberdine"] = { 0, 2, -5, 116 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 214 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 186 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 215 },
			["Kream|shekzeer"] = { 2, 1, 192, 167 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 215 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 967 },
			["Betix|shekzeer"] = { 14, 18, 96, 989 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 941 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 940 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 942 },
			["Momeny|norushen"] = { 7, 12, 38, 1031 },
			["Zerback|norushen"] = { 7, 12, 23, 1031 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 1148 },
			["Savexx|shekzeer"] = { 8, 8, 0, 1018 },
			["Angrycubanx|shekzeer"] = { 12, 3, 13, 2 },
			["Gavno|shekzeer"] = { 11, 4, 4, 938 },
			["Qwanya|shekzeer"] = { 11, 3, 26, 5 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 1135 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 1100 },
			["Karnex|shekzeer"] = { 5, 5, -4, 1067 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 1045 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 1277 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 1276 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 1183 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 63 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 1215 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 1215 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 1416 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 1099 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 1178 },
			["Kream|shekzeer"] = { 3, 1, 35, 1067 },
			["Seera|shekzeer"] = { 2, 2, 5, 1288 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 1416 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 1317 },
			["Flárin|shekzeer"] = { 3, 0, 21, 1308 },
			["Hapless|everlook"] = { 2, 1, 11, 1355 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 1067 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 1067 },
			["Marlk|shekzeer"] = { 1, 2, -3, 1342 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 1158 },
			["Ivonsa|garalon"] = { 0, 2, -25, 1355 },
			["Sangore|auberdine"] = { 0, 2, -5, 116 },
			["Yezze|shekzeer"] = { 2, 0, 13, 1313 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 887 },
			["Filmar|shekzeer"] = { 0, 1, 0, 1067 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 214 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 186 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 215 },
			["Kream|shekzeer"] = { 2, 1, 192, 167 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 215 },
		},
	},
}

