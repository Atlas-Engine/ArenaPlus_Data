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
	built = 1795953622,
	builtText = "2026-11-29 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Btix|shekzeer"] = { 9, 4, 181, 680 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 587 },
			["Domnox|auberdine"] = { 4, 4, 13, 718 },
			["Hexencheriff|garalon"] = { 1, 7, -33, 710 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 669 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 587 },
			["Dóris|ook-ook"] = { 4, 2, 32, 714 },
			["Holyknightlx|shekzeer"] = { 3, 3, 13, 713 },
			["Roels|shekzeer"] = { 3, 3, 16, 714 },
			["Wutàngclan|ook-ook"] = { 4, 2, 24, 715 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 636 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 635 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 587 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 703 },
			["Paloun|auberdine"] = { 0, 1, -8, 718 },
			["Wasabî|auberdine"] = { 0, 1, -9, 702 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Btix|shekzeer"] = { 17, 11, 416, 680 },
			["Durianlover|shekzeer"] = { 16, 9, 94, 767 },
			["Zok|shekzeer"] = { 16, 9, 72, 784 },
			["Froheostern|shekzeer"] = { 18, 6, 101, 924 },
			["Sugarbear|shekzeer"] = { 19, 5, 426, 926 },
			["Weaverok|shekzeer"] = { 8, 11, -46, 860 },
			["Сенжермэн|flamegor"] = { 9, 9, -22, 743 },
			["Jakamaestro|shekzeer"] = { 12, 4, 64, 746 },
			["ßonnießlue|shekzeer"] = { 12, 4, 36, 748 },
			["Brazqrx|shekzeer"] = { 6, 8, -10, 923 },
			["Holyknightlx|shekzeer"] = { 6, 8, -9, 713 },
			["Roels|shekzeer"] = { 6, 8, -4, 714 },
			["Savexx|shekzeer"] = { 6, 8, -39, 926 },
			["ßlinkd|shekzeer"] = { 8, 6, 37, 781 },
			["Domnox|auberdine"] = { 9, 4, 50, 718 },
			["Huanita|shekzeer"] = { 3, 10, -45, 1023 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 587 },
			["Onehitwonder|garalon"] = { 5, 8, 54, 767 },
			["Paloun|auberdine"] = { 9, 4, 54, 718 },
			["Tackiella|shekzeer"] = { 3, 10, -42, 1023 },
			["Ayvara|shekzeer"] = { 6, 6, -9, 767 },
			["Mythrugun|shekzeer"] = { 6, 6, -9, 767 },
			["Brazqr|shekzeer"] = { 7, 4, 36, 820 },
			["Commitment|shekzeer"] = { 5, 6, -34, 792 },
			["Suenelos|shekzeer"] = { 5, 6, -12, 786 },
			["Dóris|ook-ook"] = { 5, 5, 16, 714 },
			["Hexencheriff|garalon"] = { 1, 9, -52, 710 },
			["Ineo|shekzeer"] = { 2, 7, -20, 729 },
			["Orestis|norushen"] = { 3, 6, -9, 947 },
			["Skyráw|shekzeer"] = { 3, 6, -43, 947 },
			["Drumåndbåss|shekzeer"] = { 2, 6, -40, 859 },
			["Frannkytv|shekzeer"] = { 5, 3, 101, 776 },
			["Тнэш|flamegor"] = { 2, 6, -40, 858 },
			["Bachna|shekzeer"] = { 2, 5, 12, 925 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 669 },
			["Crazyskill|shekzeer"] = { 7, 0, 12, 1153 },
			["Kakalocko|shekzeer"] = { 2, 5, -13, 954 },
			["Lúná|ook-ook"] = { 0, 7, -38, 776 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 587 },
			["Smashbangz|shekzeer"] = { 5, 2, 38, 812 },
			["Wutàngclan|ook-ook"] = { 5, 2, 33, 715 },
			["Сочныиочень|flamegor"] = { 4, 3, 0, 942 },
			["Эрмантраутх|flamegor"] = { 4, 3, -2, 767 },
			["Marlkx|shekzeer"] = { 2, 3, -12, 1028 },
			["Mbäppé|auberdine"] = { 2, 3, 43, 941 },
			["Betix|shekzeer"] = { 3, 1, 31, 827 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 636 },
			["Ithildrin|mirage-raceway"] = { 3, 1, 19, 767 },
			["Jrabbit|shekzeer"] = { 2, 2, 16, 1295 },
			["Liajin|shekzeer"] = { 4, 0, 26, 1303 },
			["Sangore|auberdine"] = { 0, 4, -11, 1294 },
			["Shockpowé|shekzeer"] = { 1, 3, -4, 969 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 635 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 587 },
			["Idontflinch|garalon"] = { 1, 2, -26, 767 },
			["Kennyk|shekzeer"] = { 0, 3, -14, 1149 },
			["Nightstream|hoptallus"] = { 2, 1, 9, 947 },
			["Rodnichek|shekzeer"] = { 3, 0, 15, 1136 },
			["Salawatgetir|garalon"] = { 2, 1, 16, 767 },
			["Talbyfirst|shekzeer"] = { 1, 2, 18, 771 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1295 },
			["Coldcofeesux|shekzeer"] = { 0, 2, -15, 947 },
			["Derxibro|shekzeer"] = { 1, 0, 9, 1113 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 703 },
			["Stopfear|shekzeer"] = { 0, 1, 0, 747 },
			["Wasabî|auberdine"] = { 0, 1, -9, 702 },
			["Zhili|hoptallus"] = { 0, 1, -8, 947 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 8, 11, 766, 1235 },
			["Atamal|shekzeer"] = { 9, 0, 53, 1337 },
			["Gnomidge|hoptallus"] = { 9, 0, 46, 1376 },
			["Melatonin|everlook"] = { 9, 0, 41, 1376 },
			["Missgrip|sulfuron"] = { 0, 9, 0, 1307 },
			["Голмаш|flamegor"] = { 0, 9, -14, 1307 },
			["Derxibro|shekzeer"] = { 6, 0, 45, 1210 },
			["Savexx|shekzeer"] = { 6, 0, 45, 1198 },
			["Crazyskill|shekzeer"] = { 2, 3, 192, 1153 },
			["Rodnichekx|shekzeer"] = { 2, 3, 192, 1233 },
			["Therealfq|shekzeer"] = { 4, 0, 16, 1209 },
			["Павлорион|flamegor"] = { 1, 3, 20, 1222 },
			["Цианидвектор|flamegor"] = { 1, 3, 22, 1223 },
			["Cendriier|auberdine"] = { 2, 0, 192, 1179 },
			["Çeiçei|auberdine"] = { 0, 1, -19, 1307 },
			["Shockpowerjk|shekzeer"] = { 0, 1, 0, 1307 },
			["Фкю|flamegor"] = { 0, 1, -14, 1307 },
		},
	},
}

