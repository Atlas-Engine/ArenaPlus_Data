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
	built = 1797073227,
	builtText = "2026-12-12 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 6 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 5 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 6 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 5 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 6 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 5 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 6 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 5 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 707 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 707 },
			["Karnex|shekzeer"] = { 1, 1, 0, 707 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 707 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 6 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 5 },
			["Камбрес|flamegor"] = { 13, 13, 133, 887 },
			["Ягаа|flamegor"] = { 13, 13, 133, 887 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 918 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 917 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 944 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 962 },
			["Commitment|shekzeer"] = { 9, 1, 62, 733 },
			["Hapless|everlook"] = { 5, 4, 14, 801 },
			["Lemurians|garalon"] = { 2, 7, -30, 1010 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 887 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 887 },
			["Seera|shekzeer"] = { 5, 4, 11, 1036 },
			["Sharral|norushen"] = { 5, 4, 9, 1040 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 801 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1070 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 820 },
			["Umbrás|auberdine"] = { 5, 3, 61, 962 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1067 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1143 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 887 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 854 },
			["Bachna|shekzeer"] = { 2, 3, 16, 946 },
			["Ineo|shekzeer"] = { 2, 3, -4, 981 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1082 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1003 },
			["Huanita|shekzeer"] = { 2, 2, -1, 938 },
			["Sangore|auberdine"] = { 0, 4, -11, 1067 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 938 },
			["Савона|flamegor"] = { 1, 3, -21, 995 },
			["Хишнык|flamegor"] = { 2, 2, 20, 887 },
			["Ябо|flamegor"] = { 2, 2, 20, 1067 },
			["Betix|shekzeer"] = { 0, 3, -13, 767 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 707 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1085 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 853 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 789 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 707 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 789 },
			["Gódx|shekzeer"] = { 1, 1, -3, 868 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 867 },
			["Karnex|shekzeer"] = { 1, 1, 0, 707 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 772 },
			["Liajin|shekzeer"] = { 1, 1, 3, 867 },
			["Mists|shekzeer"] = { 2, 0, 4, 952 },
			["Tenex|norushen"] = { 0, 2, -2, 768 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1067 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 707 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 707 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 806 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 994 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 994 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 807 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1294 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1266 },
			["Kream|shekzeer"] = { 2, 2, 192, 1067 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1295 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1295 },
		},
	},
}

