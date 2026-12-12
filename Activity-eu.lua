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
	built = 1797084037,
	builtText = "2026-12-12 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 186 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 185 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 186 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 185 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 186 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 185 },
			["Камбрес|flamegor"] = { 13, 13, 133, 1068 },
			["Ягаа|flamegor"] = { 13, 13, 133, 1068 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1099 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1097 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1124 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1142 },
			["Commitment|shekzeer"] = { 9, 1, 62, 913 },
			["Hapless|everlook"] = { 5, 4, 14, 982 },
			["Lemurians|garalon"] = { 2, 7, -30, 1190 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1068 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1068 },
			["Seera|shekzeer"] = { 5, 4, 11, 1216 },
			["Sharral|norushen"] = { 5, 4, 9, 1220 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 982 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1250 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 1000 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1142 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1248 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1323 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1068 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1034 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1127 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1161 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1262 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1183 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1118 },
			["Sangore|auberdine"] = { 0, 4, -11, 1248 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1118 },
			["Савона|flamegor"] = { 1, 3, -21, 1175 },
			["Хишнык|flamegor"] = { 2, 2, 20, 1068 },
			["Ябо|flamegor"] = { 2, 2, 20, 1248 },
			["Betix|shekzeer"] = { 0, 3, -13, 948 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 888 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1266 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1033 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 969 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 888 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 969 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1048 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1047 },
			["Karnex|shekzeer"] = { 1, 1, 0, 888 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 952 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1047 },
			["Mists|shekzeer"] = { 2, 0, 4, 1132 },
			["Tenex|norushen"] = { 0, 2, -2, 948 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1248 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 888 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 888 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 986 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1174 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1174 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 987 },
		},
		[2] = {
			["Kream|shekzeer"] = { 2, 2, 192, 1248 },
		},
	},
}

