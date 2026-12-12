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
	built = 1797080430,
	builtText = "2026-12-12 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 126 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 125 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 126 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 125 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 126 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 125 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 126 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 125 },
			["Камбрес|flamegor"] = { 13, 13, 133, 1008 },
			["Ягаа|flamegor"] = { 13, 13, 133, 1008 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1039 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1037 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1064 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1082 },
			["Commitment|shekzeer"] = { 9, 1, 62, 853 },
			["Hapless|everlook"] = { 5, 4, 14, 921 },
			["Lemurians|garalon"] = { 2, 7, -30, 1130 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1008 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1008 },
			["Seera|shekzeer"] = { 5, 4, 11, 1156 },
			["Sharral|norushen"] = { 5, 4, 9, 1160 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 921 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1190 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 940 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1082 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1188 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1263 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1008 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 974 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1066 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1101 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1202 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1123 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1058 },
			["Sangore|auberdine"] = { 0, 4, -11, 1188 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1058 },
			["Савона|flamegor"] = { 1, 3, -21, 1115 },
			["Хишнык|flamegor"] = { 2, 2, 20, 1008 },
			["Ябо|flamegor"] = { 2, 2, 20, 1188 },
			["Betix|shekzeer"] = { 0, 3, -13, 887 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 828 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1205 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 973 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 909 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 828 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 909 },
			["Gódx|shekzeer"] = { 1, 1, -3, 988 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 987 },
			["Karnex|shekzeer"] = { 1, 1, 0, 828 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 892 },
			["Liajin|shekzeer"] = { 1, 1, 3, 987 },
			["Mists|shekzeer"] = { 2, 0, 4, 1072 },
			["Tenex|norushen"] = { 0, 2, -2, 888 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1188 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 828 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 828 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 926 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1114 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1114 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 927 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1414 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1386 },
			["Kream|shekzeer"] = { 2, 2, 192, 1188 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1415 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1415 },
		},
	},
}

