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
	built = 1797094829,
	builtText = "2026-12-12 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 366 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 365 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 366 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 365 },
			["Камбрес|flamegor"] = { 13, 13, 133, 1247 },
			["Ягаа|flamegor"] = { 13, 13, 133, 1247 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1279 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1277 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1304 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1322 },
			["Commitment|shekzeer"] = { 9, 1, 62, 1093 },
			["Hapless|everlook"] = { 5, 4, 14, 1161 },
			["Lemurians|garalon"] = { 2, 7, -30, 1370 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1247 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1247 },
			["Seera|shekzeer"] = { 5, 4, 11, 1396 },
			["Sharral|norushen"] = { 5, 4, 9, 1400 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 1161 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1430 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 1180 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1322 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1427 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1247 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1214 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1306 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1341 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1363 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1298 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1298 },
			["Савона|flamegor"] = { 1, 3, -21, 1355 },
			["Хишнык|flamegor"] = { 2, 2, 20, 1247 },
			["Betix|shekzeer"] = { 0, 3, -13, 1127 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 1067 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1213 },
			["Ябо|flamegor"] = { 2, 1, 20, 1427 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 1149 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 1067 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 1149 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1228 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1227 },
			["Karnex|shekzeer"] = { 1, 1, 0, 1067 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 1132 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1227 },
			["Mists|shekzeer"] = { 2, 0, 4, 1312 },
			["Sangore|auberdine"] = { 0, 2, -6, 1427 },
			["Tenex|norushen"] = { 0, 2, -2, 1128 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1427 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 1067 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 1067 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 1166 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1354 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1354 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 1167 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 1427 },
		},
	},
}

