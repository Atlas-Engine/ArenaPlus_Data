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
	built = 1796486423,
	builtText = "2026-12-05 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 3, 0, 3, 16 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 2 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 2 },
		},
		[2] = {
			["Sangore|auberdine"] = { 1, 0, 96, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 107 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 129 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 129 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 164 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 16 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 2 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 2 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 159 },
		},
		[2] = {
			["Sangore|auberdine"] = { 1, 0, 96, 50 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 107 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 129 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 129 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 164 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 16 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 2 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 2 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 159 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 259 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 258 },
		},
		[2] = {
			["Sangore|auberdine"] = { 1, 0, 96, 50 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 4, 3, 6, 107 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 129 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 129 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 164 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 16 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 2 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 2 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 159 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 259 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 258 },
			["Zhili|hoptallus"] = { 0, 1, -3, 647 },
		},
		[2] = {
			["Sangore|auberdine"] = { 1, 0, 96, 50 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 955 },
			["Savexx|shekzeer"] = { 14, 14, 14, 935 },
			["Lemurians|garalon"] = { 10, 17, 73, 1037 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 827 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 874 },
			["Zabir|everlook"] = { 14, 8, 73, 939 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 1086 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 1007 },
			["Xpa|everlook"] = { 8, 10, -76, 1007 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 756 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 1187 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 827 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 827 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 1110 },
			["Marlk|shekzeer"] = { 6, 5, 26, 939 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 1036 },
			["Domnox|auberdine"] = { 2, 8, -7, 967 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 1036 },
			["Brazqrx|shekzeer"] = { 2, 6, -53, 259 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 1116 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 1116 },
			["Madaurmada|shekzeer"] = { 4, 3, 6, 107 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 129 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 129 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 967 },
			["Alesant|shekzeer"] = { 1, 3, 5, 1139 },
			["Betix|shekzeer"] = { 0, 4, -16, 1165 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 1042 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 827 },
			["Sapmere|auberdine"] = { 1, 3, -7, 1021 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 164 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 16 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 999 },
			["Premanchan|everlook"] = { 0, 3, -27, 1115 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 2 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 2 },
			["Wasabî|auberdine"] = { 1, 2, 4, 999 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 159 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 1285 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 1007 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 258 },
			["Lastà|everlook"] = { 0, 2, -24, 1114 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 1007 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 1061 },
			["Zhili|hoptallus"] = { 0, 2, -4, 647 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 1007 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1307 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1326 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 1139 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 1007 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 1133 },
			["Mistone|shekzeer"] = { 1, 0, 9, 757 },
			["Seera|shekzeer"] = { 0, 1, -11, 1031 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 1187 },
			["Inhale|hoptallus"] = { 3, 11, 288, 1312 },
			["Longshen|everlook"] = { 3, 11, 287, 1313 },
			["Рыкай|flamegor"] = { 11, 1, 143, 1187 },
			["Holylax|garalon"] = { 9, 1, 36, 1187 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1367 },
			["Bulba|auberdine"] = { 0, 3, 0, 1433 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1392 },
			["Tamr|auberdine"] = { 0, 3, 0, 1384 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1371 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 1318 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1394 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 1187 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1323 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1307 },
			["Sangore|auberdine"] = { 1, 0, 96, 50 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1390 },
		},
	},
}

