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
	built = 1796490025,
	builtText = "2026-12-05 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 1, 0, 2, 9 },
			["Yhwatch|shekzeer"] = { 1, 0, 2, 8 },
		},
		[2] = {
			["Ceendare|auberdine"] = { 2, 7, 192, 27 },
			["Bulba|auberdine"] = { 1, 7, 96, 27 },
			["Tamr|auberdine"] = { 1, 7, 96, 27 },
			["Hekpo|norushen"] = { 0, 3, 0, 24 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 167 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 76 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 62 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 62 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 2, 9 },
			["Yhwatch|shekzeer"] = { 1, 0, 2, 8 },
		},
		[2] = {
			["Ceendare|auberdine"] = { 2, 7, 192, 27 },
			["Bulba|auberdine"] = { 1, 7, 96, 27 },
			["Tamr|auberdine"] = { 1, 7, 96, 27 },
			["Hekpo|norushen"] = { 0, 3, 0, 24 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 23 },
			["Sangore|auberdine"] = { 1, 0, 96, 110 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 167 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 189 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 189 },
			["Biggestegoeu|shekzeer"] = { 2, 2, -16, 9 },
			["Yhwatch|shekzeer"] = { 2, 2, -13, 8 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 76 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 62 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 62 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 319 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 318 },
		},
		[2] = {
			["Ceendare|auberdine"] = { 2, 7, 192, 27 },
			["Bulba|auberdine"] = { 1, 7, 96, 27 },
			["Tamr|auberdine"] = { 1, 7, 96, 27 },
			["Hekpo|norushen"] = { 0, 3, 0, 24 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 23 },
			["Sangore|auberdine"] = { 1, 0, 96, 110 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 167 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 189 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 189 },
			["Biggestegoeu|shekzeer"] = { 2, 2, -16, 9 },
			["Yhwatch|shekzeer"] = { 2, 2, -13, 8 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 76 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 62 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 62 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 319 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 318 },
			["Zhili|hoptallus"] = { 0, 1, -3, 707 },
		},
		[2] = {
			["Ceendare|auberdine"] = { 2, 7, 192, 27 },
			["Bulba|auberdine"] = { 1, 7, 96, 27 },
			["Tamr|auberdine"] = { 1, 7, 96, 27 },
			["Hekpo|norushen"] = { 0, 3, 0, 24 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 23 },
			["Sangore|auberdine"] = { 1, 0, 96, 110 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 1015 },
			["Savexx|shekzeer"] = { 14, 14, 14, 995 },
			["Lemurians|garalon"] = { 10, 17, 73, 1097 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 887 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 934 },
			["Zabir|everlook"] = { 14, 8, 73, 999 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 1146 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 1067 },
			["Xpa|everlook"] = { 8, 10, -76, 1067 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 816 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 1247 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 887 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 887 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 1170 },
			["Marlk|shekzeer"] = { 6, 5, 26, 999 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 1096 },
			["Domnox|auberdine"] = { 2, 8, -7, 1027 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 1096 },
			["Brazqrx|shekzeer"] = { 2, 6, -53, 319 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 1176 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 1176 },
			["Madaurmada|shekzeer"] = { 4, 3, 6, 167 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 189 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 189 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 1027 },
			["Alesant|shekzeer"] = { 1, 3, 5, 1199 },
			["Betix|shekzeer"] = { 0, 4, -16, 1225 },
			["Biggestegoeu|shekzeer"] = { 2, 2, -16, 9 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 1102 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 887 },
			["Sapmere|auberdine"] = { 1, 3, -7, 1081 },
			["Yhwatch|shekzeer"] = { 2, 2, -13, 8 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 76 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 1059 },
			["Premanchan|everlook"] = { 0, 3, -27, 1175 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 62 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 62 },
			["Wasabî|auberdine"] = { 1, 2, 4, 1059 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 1345 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 1067 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 318 },
			["Lastà|everlook"] = { 0, 2, -24, 1174 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 1067 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 1121 },
			["Zhili|hoptallus"] = { 0, 2, -4, 707 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 1067 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1367 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1386 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 1199 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 1067 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 1193 },
			["Mistone|shekzeer"] = { 1, 0, 9, 817 },
			["Seera|shekzeer"] = { 0, 1, -11, 1091 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 1247 },
			["Рыкай|flamegor"] = { 11, 1, 143, 1247 },
			["Holylax|garalon"] = { 9, 1, 36, 1247 },
			["Ceendare|auberdine"] = { 2, 7, 192, 27 },
			["Bulba|auberdine"] = { 1, 7, 96, 27 },
			["Inhale|hoptallus"] = { 0, 8, 0, 1372 },
			["Longshen|everlook"] = { 0, 8, 0, 1373 },
			["Tamr|auberdine"] = { 1, 7, 96, 27 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1427 },
			["Hekpo|norushen"] = { 0, 3, 0, 24 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 23 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1431 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 1247 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1383 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1367 },
			["Sangore|auberdine"] = { 1, 0, 96, 110 },
			["Therealfq|shekzeer"] = { 0, 1, -16, 1378 },
		},
	},
}

