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
	built = 1795960838,
	builtText = "2026-11-29 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Holylax|garalon"] = { 7, 0, 39, 46 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 2, 0, 29, 92 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 71 },
			["Holylax|garalon"] = { 7, 0, 39, 46 },
			["Skorpiys|norushen"] = { 7, 0, 37, 61 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 54 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 62 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 2, 0, 29, 92 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 71 },
			["Holylax|garalon"] = { 7, 0, 39, 46 },
			["Skorpiys|norushen"] = { 7, 0, 37, 61 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 54 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 62 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilfeather|shekzeer"] = { 9, 4, -13, 708 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 708 },
			["Kakalocko|shekzeer"] = { 2, 0, 29, 92 },
			["Zipzipzapzap|shekzeer"] = { 0, 1, -11, 708 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 71 },
			["Holylax|garalon"] = { 7, 0, 39, 46 },
			["Skorpiys|norushen"] = { 7, 0, 37, 61 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 54 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 62 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Btix|shekzeer"] = { 17, 11, 416, 800 },
			["Durianlover|shekzeer"] = { 16, 9, 94, 888 },
			["Zok|shekzeer"] = { 16, 9, 72, 904 },
			["Froheostern|shekzeer"] = { 18, 6, 101, 1045 },
			["Sugarbear|shekzeer"] = { 19, 5, 426, 1047 },
			["Weaverok|shekzeer"] = { 8, 11, -46, 980 },
			["Сенжермэн|flamegor"] = { 9, 9, -22, 863 },
			["Jakamaestro|shekzeer"] = { 12, 4, 64, 866 },
			["ßonnießlue|shekzeer"] = { 12, 4, 36, 869 },
			["Brazqrx|shekzeer"] = { 6, 8, -10, 1044 },
			["Holyknightlx|shekzeer"] = { 6, 8, -9, 834 },
			["Roels|shekzeer"] = { 6, 8, -4, 834 },
			["Savexx|shekzeer"] = { 6, 8, -39, 1046 },
			["ßlinkd|shekzeer"] = { 8, 6, 37, 902 },
			["Domnox|auberdine"] = { 9, 4, 50, 839 },
			["Huanita|shekzeer"] = { 3, 10, -45, 1143 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 708 },
			["Onehitwonder|garalon"] = { 5, 8, 54, 888 },
			["Paloun|auberdine"] = { 9, 4, 54, 839 },
			["Tackiella|shekzeer"] = { 3, 10, -42, 1143 },
			["Ayvara|shekzeer"] = { 6, 6, -9, 888 },
			["Mythrugun|shekzeer"] = { 6, 6, -9, 888 },
			["Brazqr|shekzeer"] = { 7, 4, 36, 940 },
			["Commitment|shekzeer"] = { 5, 6, -34, 912 },
			["Suenelos|shekzeer"] = { 5, 6, -12, 906 },
			["Dóris|ook-ook"] = { 5, 5, 16, 835 },
			["Hexencheriff|garalon"] = { 1, 9, -52, 830 },
			["Ineo|shekzeer"] = { 2, 7, -20, 849 },
			["Kakalocko|shekzeer"] = { 4, 5, 16, 92 },
			["Orestis|norushen"] = { 3, 6, -9, 1068 },
			["Skyráw|shekzeer"] = { 3, 6, -43, 1068 },
			["Drumåndbåss|shekzeer"] = { 2, 6, -40, 979 },
			["Frannkytv|shekzeer"] = { 5, 3, 101, 896 },
			["Тнэш|flamegor"] = { 2, 6, -40, 978 },
			["Bachna|shekzeer"] = { 2, 5, 12, 1045 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 789 },
			["Crazyskill|shekzeer"] = { 7, 0, 12, 1274 },
			["Lúná|ook-ook"] = { 0, 7, -38, 897 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 708 },
			["Smashbangz|shekzeer"] = { 5, 2, 38, 932 },
			["Wutàngclan|ook-ook"] = { 5, 2, 33, 835 },
			["Сочныиочень|flamegor"] = { 4, 3, 0, 1062 },
			["Эрмантраутх|flamegor"] = { 4, 3, -2, 888 },
			["Marlkx|shekzeer"] = { 2, 3, -12, 1149 },
			["Mbäppé|auberdine"] = { 2, 3, 43, 1062 },
			["Betix|shekzeer"] = { 3, 1, 31, 947 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 756 },
			["Ithildrin|mirage-raceway"] = { 3, 1, 19, 888 },
			["Jrabbit|shekzeer"] = { 2, 2, 16, 1415 },
			["Liajin|shekzeer"] = { 4, 0, 26, 1423 },
			["Sangore|auberdine"] = { 0, 4, -11, 1415 },
			["Shockpowé|shekzeer"] = { 1, 3, -4, 1090 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 755 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 708 },
			["Idontflinch|garalon"] = { 1, 2, -26, 888 },
			["Kennyk|shekzeer"] = { 0, 3, -14, 1269 },
			["Nightstream|hoptallus"] = { 2, 1, 9, 1068 },
			["Rodnichek|shekzeer"] = { 3, 0, 15, 1256 },
			["Salawatgetir|garalon"] = { 2, 1, 16, 888 },
			["Talbyfirst|shekzeer"] = { 1, 2, 18, 892 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1415 },
			["Coldcofeesux|shekzeer"] = { 0, 2, -15, 1068 },
			["Derxibro|shekzeer"] = { 1, 0, 9, 1233 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 823 },
			["Stopfear|shekzeer"] = { 0, 1, 0, 868 },
			["Wasabî|auberdine"] = { 0, 1, -9, 823 },
			["Zhili|hoptallus"] = { 0, 1, -8, 1068 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 8, 11, 766, 1356 },
			["Missgrip|sulfuron"] = { 0, 9, 0, 1428 },
			["Голмаш|flamegor"] = { 0, 9, -14, 1428 },
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 71 },
			["Holylax|garalon"] = { 7, 0, 39, 46 },
			["Skorpiys|norushen"] = { 7, 0, 37, 61 },
			["Derxibro|shekzeer"] = { 6, 0, 45, 1330 },
			["Savexx|shekzeer"] = { 6, 0, 45, 1318 },
			["Crazyskill|shekzeer"] = { 2, 3, 192, 1274 },
			["Rodnichekx|shekzeer"] = { 2, 3, 192, 1354 },
			["Therealfq|shekzeer"] = { 5, 0, 16, 54 },
			["Павлорион|flamegor"] = { 1, 3, 20, 1343 },
			["Цианидвектор|flamegor"] = { 1, 3, 22, 1343 },
			["Cendriier|auberdine"] = { 2, 0, 192, 1299 },
			["Çeiçei|auberdine"] = { 0, 1, -19, 1428 },
			["Shockpowerjk|shekzeer"] = { 0, 1, 0, 1427 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 62 },
			["Фкю|flamegor"] = { 0, 1, -14, 1428 },
		},
	},
}

