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
	built = 1795950023,
	builtText = "2026-11-29 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Durianlover|shekzeer"] = { 11, 7, 55, 707 },
			["Сенжермэн|flamegor"] = { 9, 9, -22, 683 },
			["Holyknightlx|shekzeer"] = { 6, 8, -9, 653 },
			["Roels|shekzeer"] = { 6, 8, -4, 654 },
			["ßonnießlue|shekzeer"] = { 12, 2, 70, 688 },
			["Btix|shekzeer"] = { 9, 4, 181, 620 },
			["Domnox|auberdine"] = { 9, 4, 50, 658 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 527 },
			["Onehitwonder|garalon"] = { 5, 8, 54, 707 },
			["Paloun|auberdine"] = { 9, 4, 54, 658 },
			["Ayvara|shekzeer"] = { 6, 6, -9, 707 },
			["Mythrugun|shekzeer"] = { 6, 6, -9, 707 },
			["Dóris|ook-ook"] = { 5, 5, 16, 654 },
			["Hexencheriff|garalon"] = { 1, 9, -52, 650 },
			["Frannkytv|shekzeer"] = { 5, 3, 101, 716 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 609 },
			["Lúná|ook-ook"] = { 0, 7, -38, 716 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 527 },
			["Wutàngclan|ook-ook"] = { 5, 2, 33, 655 },
			["Jakamaestro|shekzeer"] = { 5, 1, 34, 686 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 576 },
			["Ithildrin|mirage-raceway"] = { 3, 1, 19, 707 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 575 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 527 },
			["Ineo|shekzeer"] = { 0, 3, -12, 669 },
			["Salawatgetir|garalon"] = { 2, 1, 16, 707 },
			["Talbyfirst|shekzeer"] = { 1, 2, 18, 711 },
			["Idontflinch|garalon"] = { 0, 2, -34, 707 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 643 },
			["Stopfear|shekzeer"] = { 0, 1, 0, 687 },
			["Wasabî|auberdine"] = { 0, 1, -9, 642 },
			["Эрмантраутх|flamegor"] = { 0, 1, -12, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Btix|shekzeer"] = { 17, 11, 416, 620 },
			["Durianlover|shekzeer"] = { 16, 9, 94, 707 },
			["Zok|shekzeer"] = { 16, 9, 72, 724 },
			["Froheostern|shekzeer"] = { 18, 6, 101, 864 },
			["Sugarbear|shekzeer"] = { 19, 5, 426, 866 },
			["Weaverok|shekzeer"] = { 8, 11, -46, 800 },
			["Сенжермэн|flamegor"] = { 9, 9, -22, 683 },
			["Jakamaestro|shekzeer"] = { 12, 4, 64, 686 },
			["ßonnießlue|shekzeer"] = { 12, 4, 36, 688 },
			["Brazqrx|shekzeer"] = { 6, 8, -10, 863 },
			["Holyknightlx|shekzeer"] = { 6, 8, -9, 653 },
			["Roels|shekzeer"] = { 6, 8, -4, 654 },
			["Savexx|shekzeer"] = { 6, 8, -39, 866 },
			["ßlinkd|shekzeer"] = { 8, 6, 37, 721 },
			["Domnox|auberdine"] = { 9, 4, 50, 658 },
			["Huanita|shekzeer"] = { 3, 10, -45, 963 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 527 },
			["Onehitwonder|garalon"] = { 5, 8, 54, 707 },
			["Paloun|auberdine"] = { 9, 4, 54, 658 },
			["Tackiella|shekzeer"] = { 3, 10, -42, 963 },
			["Ayvara|shekzeer"] = { 6, 6, -9, 707 },
			["Mythrugun|shekzeer"] = { 6, 6, -9, 707 },
			["Brazqr|shekzeer"] = { 7, 4, 36, 760 },
			["Commitment|shekzeer"] = { 5, 6, -34, 732 },
			["Suenelos|shekzeer"] = { 5, 6, -12, 726 },
			["Dóris|ook-ook"] = { 5, 5, 16, 654 },
			["Hexencheriff|garalon"] = { 1, 9, -52, 650 },
			["Ineo|shekzeer"] = { 2, 7, -20, 669 },
			["Orestis|norushen"] = { 3, 6, -9, 887 },
			["Skyráw|shekzeer"] = { 3, 6, -43, 887 },
			["Drumåndbåss|shekzeer"] = { 2, 6, -40, 799 },
			["Frannkytv|shekzeer"] = { 5, 3, 101, 716 },
			["Тнэш|flamegor"] = { 2, 6, -40, 798 },
			["Bachna|shekzeer"] = { 2, 5, 12, 865 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 609 },
			["Crazyskill|shekzeer"] = { 7, 0, 12, 1093 },
			["Kakalocko|shekzeer"] = { 2, 5, -13, 894 },
			["Lúná|ook-ook"] = { 0, 7, -38, 716 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 527 },
			["Smashbangz|shekzeer"] = { 5, 2, 38, 752 },
			["Wutàngclan|ook-ook"] = { 5, 2, 33, 655 },
			["Сочныиочень|flamegor"] = { 4, 3, 0, 882 },
			["Эрмантраутх|flamegor"] = { 4, 3, -2, 707 },
			["Marlkx|shekzeer"] = { 2, 3, -12, 968 },
			["Mbäppé|auberdine"] = { 2, 3, 43, 881 },
			["Betix|shekzeer"] = { 3, 1, 31, 767 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 576 },
			["Ithildrin|mirage-raceway"] = { 3, 1, 19, 707 },
			["Jrabbit|shekzeer"] = { 2, 2, 16, 1235 },
			["Liajin|shekzeer"] = { 4, 0, 26, 1243 },
			["Sangore|auberdine"] = { 0, 4, -11, 1234 },
			["Shockpowé|shekzeer"] = { 1, 3, -4, 909 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 575 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 527 },
			["Idontflinch|garalon"] = { 1, 2, -26, 707 },
			["Kennyk|shekzeer"] = { 0, 3, -14, 1089 },
			["Nightstream|hoptallus"] = { 2, 1, 9, 887 },
			["Rodnichek|shekzeer"] = { 3, 0, 15, 1076 },
			["Salawatgetir|garalon"] = { 2, 1, 16, 707 },
			["Talbyfirst|shekzeer"] = { 1, 2, 18, 711 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1235 },
			["Coldcofeesux|shekzeer"] = { 0, 2, -15, 887 },
			["Derxibro|shekzeer"] = { 1, 0, 9, 1053 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 643 },
			["Stopfear|shekzeer"] = { 0, 1, 0, 687 },
			["Wasabî|auberdine"] = { 0, 1, -9, 642 },
			["Zhili|hoptallus"] = { 0, 1, -8, 887 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 8, 11, 766, 1175 },
			["Голмаш|flamegor"] = { 0, 14, -20, 1247 },
			["Atamal|shekzeer"] = { 9, 0, 53, 1277 },
			["Gnomidge|hoptallus"] = { 9, 0, 46, 1316 },
			["Melatonin|everlook"] = { 9, 0, 41, 1316 },
			["Missgrip|sulfuron"] = { 0, 9, 0, 1247 },
			["Derxibro|shekzeer"] = { 6, 0, 45, 1150 },
			["Savexx|shekzeer"] = { 6, 0, 45, 1138 },
			["Crazyskill|shekzeer"] = { 2, 3, 192, 1093 },
			["Rodnichekx|shekzeer"] = { 2, 3, 192, 1173 },
			["Рыкай|flamegor"] = { 0, 5, -15, 1427 },
			["Therealfq|shekzeer"] = { 4, 0, 16, 1149 },
			["Павлорион|flamegor"] = { 1, 3, 20, 1162 },
			["Цианидвектор|flamegor"] = { 1, 3, 22, 1163 },
			["Cendriier|auberdine"] = { 2, 0, 192, 1119 },
			["Çeiçei|auberdine"] = { 0, 1, -19, 1247 },
			["Shockpowerjk|shekzeer"] = { 0, 1, 0, 1247 },
			["Фкю|flamegor"] = { 0, 1, -14, 1247 },
		},
	},
}

