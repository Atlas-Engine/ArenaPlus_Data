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
	built = 1797076826,
	builtText = "2026-12-12 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 66 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 65 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 66 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 65 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 66 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 65 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 66 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 65 },
			["Камбрес|flamegor"] = { 13, 13, 133, 947 },
			["Ягаа|flamegor"] = { 13, 13, 133, 947 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 978 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 977 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1004 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1021 },
			["Commitment|shekzeer"] = { 9, 1, 62, 793 },
			["Hapless|everlook"] = { 5, 4, 14, 861 },
			["Lemurians|garalon"] = { 2, 7, -30, 1070 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 947 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 947 },
			["Seera|shekzeer"] = { 5, 4, 11, 1096 },
			["Sharral|norushen"] = { 5, 4, 9, 1100 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 861 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1130 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 880 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1022 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1127 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1203 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 947 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 914 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1006 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1041 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1142 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1063 },
			["Huanita|shekzeer"] = { 2, 2, -1, 998 },
			["Sangore|auberdine"] = { 0, 4, -11, 1127 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 998 },
			["Савона|flamegor"] = { 1, 3, -21, 1055 },
			["Хишнык|flamegor"] = { 2, 2, 20, 947 },
			["Ябо|flamegor"] = { 2, 2, 20, 1127 },
			["Betix|shekzeer"] = { 0, 3, -13, 827 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 767 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1145 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 913 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 849 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 767 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 849 },
			["Gódx|shekzeer"] = { 1, 1, -3, 928 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 927 },
			["Karnex|shekzeer"] = { 1, 1, 0, 767 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 832 },
			["Liajin|shekzeer"] = { 1, 1, 3, 927 },
			["Mists|shekzeer"] = { 2, 0, 4, 1012 },
			["Tenex|norushen"] = { 0, 2, -2, 828 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1127 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 767 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 767 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 866 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1054 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1054 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 867 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1354 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1326 },
			["Kream|shekzeer"] = { 2, 2, 192, 1127 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1355 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1355 },
		},
	},
}

