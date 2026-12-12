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
	built = 1797091228,
	builtText = "2026-12-12 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 306 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 305 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 306 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 305 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 306 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 305 },
			["Камбрес|flamegor"] = { 13, 13, 133, 1187 },
			["Ягаа|flamegor"] = { 13, 13, 133, 1187 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1218 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1217 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1244 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1262 },
			["Commitment|shekzeer"] = { 9, 1, 62, 1033 },
			["Hapless|everlook"] = { 5, 4, 14, 1101 },
			["Lemurians|garalon"] = { 2, 7, -30, 1310 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1187 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1187 },
			["Seera|shekzeer"] = { 5, 4, 11, 1336 },
			["Sharral|norushen"] = { 5, 4, 9, 1340 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 1101 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1370 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 1120 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1262 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1367 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1187 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1154 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1246 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1281 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1382 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1303 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1238 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1238 },
			["Савона|flamegor"] = { 1, 3, -21, 1295 },
			["Хишнык|flamegor"] = { 2, 2, 20, 1187 },
			["Ябо|flamegor"] = { 2, 2, 20, 1367 },
			["Betix|shekzeer"] = { 0, 3, -13, 1067 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 1007 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1385 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1153 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 1089 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 1007 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 1089 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1168 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1167 },
			["Karnex|shekzeer"] = { 1, 1, 0, 1007 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 1072 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1167 },
			["Mists|shekzeer"] = { 2, 0, 4, 1252 },
			["Sangore|auberdine"] = { 0, 2, -6, 1367 },
			["Tenex|norushen"] = { 0, 2, -2, 1068 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1367 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 1007 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 1007 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 1106 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1294 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1294 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 1107 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 1367 },
		},
	},
}

