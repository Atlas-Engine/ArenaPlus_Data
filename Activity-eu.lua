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
	built = 1796479231,
	builtText = "2026-12-05 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 9 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 9 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 44 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 9 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 9 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 44 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 39 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 139 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 138 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 9 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 9 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 44 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 39 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 139 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 138 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 6, 2, 38, 708 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 56, 708 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 9 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 9 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 44 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 39 },
			["Brazqrx|shekzeer"] = { 0, 2, -24, 139 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 138 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -10, 708 },
			["Kakalocko|shekzeer"] = { 0, 1, -5, 636 },
			["Mistone|shekzeer"] = { 1, 0, 9, 637 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 708 },
			["Zhili|hoptallus"] = { 0, 1, -3, 528 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 18, 12, 94, 835 },
			["Savexx|shekzeer"] = { 14, 14, 14, 815 },
			["Lemurians|garalon"] = { 10, 17, 73, 917 },
			["Abdiwallahi|shekzeer"] = { 19, 7, 164, 708 },
			["Frannkytv|shekzeer"] = { 11, 14, 0, 754 },
			["Zabir|everlook"] = { 14, 8, 73, 819 },
			["Reginalds|shekzeer"] = { 9, 11, -8, 966 },
			["Heyblinkin|shekzeer"] = { 8, 10, -2, 888 },
			["Xpa|everlook"] = { 8, 10, -76, 888 },
			["Kakalocko|shekzeer"] = { 3, 11, -26, 636 },
			["Khobkhunkrap|shekzeer"] = { 11, 3, 34, 1068 },
			["Lilrooster|shekzeer"] = { 9, 5, 21, 708 },
			["Tilirao|mirage-raceway"] = { 4, 9, 28, 708 },
			["Сенжермэн|flamegor"] = { 4, 8, -35, 990 },
			["Marlk|shekzeer"] = { 6, 5, 26, 819 },
			["Ayvara|shekzeer"] = { 7, 3, 47, 916 },
			["Domnox|auberdine"] = { 2, 8, -7, 847 },
			["Mythrugun|shekzeer"] = { 7, 3, 47, 916 },
			["Brazqrx|shekzeer"] = { 2, 6, -53, 139 },
			["Thepríest|mirage-raceway"] = { 8, 0, 74, 996 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 8, 0, 171, 996 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 9 },
			["Qwanya|shekzeer"] = { 5, 1, 79, 9 },
			["Tchaktchac|auberdine"] = { 1, 5, -1, 847 },
			["Alesant|shekzeer"] = { 1, 3, 5, 1019 },
			["Betix|shekzeer"] = { 0, 4, -16, 1045 },
			["Bikethiefx|shekzeer"] = { 3, 1, 63, 923 },
			["Coldcofeesux|shekzeer"] = { 1, 3, -7, 708 },
			["Sapmere|auberdine"] = { 1, 3, -7, 901 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 44 },
			["Mwaniel|auberdine"] = { 1, 2, 5, 879 },
			["Premanchan|everlook"] = { 0, 3, -27, 995 },
			["Wasabî|auberdine"] = { 1, 2, 4, 879 },
			["Yhwatch|shekzeer"] = { 1, 2, -15, 39 },
			["Bakomba|shekzeer"] = { 2, 0, 10, 1165 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 888 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 138 },
			["Lastà|everlook"] = { 0, 2, -24, 995 },
			["Nightstream|hoptallus"] = { 1, 1, 16, 888 },
			["Ñqqa|shekzeer"] = { 0, 2, 0, 941 },
			["Zhili|hoptallus"] = { 0, 2, -4, 528 },
			["Zirkniaq|shekzeer"] = { 1, 1, 9, 888 },
			["Flárin|shekzeer"] = { 1, 0, 6, 1187 },
			["Flárín|shekzeer"] = { 1, 0, 4, 1206 },
			["Fünfgizelp|everlook"] = { 0, 1, 0, 1019 },
			["Kalreth|shekzeer"] = { 0, 1, -11, 888 },
			["Ludiwig|shekzeer"] = { 0, 1, -5, 1013 },
			["Mistone|shekzeer"] = { 1, 0, 9, 637 },
			["Seera|shekzeer"] = { 0, 1, -11, 911 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 11, -85, 1068 },
			["Inhale|hoptallus"] = { 3, 11, 288, 1193 },
			["Longshen|everlook"] = { 3, 11, 287, 1193 },
			["Рыкай|flamegor"] = { 11, 1, 143, 1068 },
			["Holylax|garalon"] = { 9, 1, 36, 1068 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 1248 },
			["Bulba|auberdine"] = { 0, 3, 0, 1313 },
			["Cendriier|auberdine"] = { 0, 3, 0, 1272 },
			["Tamr|auberdine"] = { 0, 3, 0, 1264 },
			["Skorpiys|norushen"] = { 2, 0, 10, 1251 },
			["Therealfq|shekzeer"] = { 1, 1, -14, 1198 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 1274 },
			["Arabicano|shekzeer"] = { 1, 0, 24, 1068 },
			["Derxi|shekzeer"] = { 0, 1, 0, 1203 },
			["Flárin|shekzeer"] = { 1, 0, 21, 1187 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 1270 },
		},
	},
}

