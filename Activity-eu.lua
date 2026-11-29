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
	built = 1795957225,
	builtText = "2026-11-29 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 2, 0, 29, 32 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 7, 0, 37, 1 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 1 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 2, 0, 29, 32 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 7, 0, 37, 1 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 1 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kakalocko|shekzeer"] = { 2, 0, 29, 32 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 7, 0, 37, 1 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 1 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilfeather|shekzeer"] = { 9, 4, -13, 647 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 647 },
			["Kakalocko|shekzeer"] = { 2, 0, 29, 32 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 6, 696 },
			["Yhwatch|shekzeer"] = { 1, 0, 7, 695 },
			["Zipzipzapzap|shekzeer"] = { 0, 1, -11, 647 },
		},
		[2] = {
			["Skorpiys|norushen"] = { 7, 0, 37, 1 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 1 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Btix|shekzeer"] = { 17, 11, 416, 740 },
			["Durianlover|shekzeer"] = { 16, 9, 94, 827 },
			["Zok|shekzeer"] = { 16, 9, 72, 844 },
			["Froheostern|shekzeer"] = { 18, 6, 101, 984 },
			["Sugarbear|shekzeer"] = { 19, 5, 426, 986 },
			["Weaverok|shekzeer"] = { 8, 11, -46, 920 },
			["Сенжермэн|flamegor"] = { 9, 9, -22, 803 },
			["Jakamaestro|shekzeer"] = { 12, 4, 64, 806 },
			["ßonnießlue|shekzeer"] = { 12, 4, 36, 808 },
			["Brazqrx|shekzeer"] = { 6, 8, -10, 983 },
			["Holyknightlx|shekzeer"] = { 6, 8, -9, 773 },
			["Roels|shekzeer"] = { 6, 8, -4, 774 },
			["Savexx|shekzeer"] = { 6, 8, -39, 986 },
			["ßlinkd|shekzeer"] = { 8, 6, 37, 841 },
			["Domnox|auberdine"] = { 9, 4, 50, 778 },
			["Huanita|shekzeer"] = { 3, 10, -45, 1083 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 647 },
			["Onehitwonder|garalon"] = { 5, 8, 54, 827 },
			["Paloun|auberdine"] = { 9, 4, 54, 778 },
			["Tackiella|shekzeer"] = { 3, 10, -42, 1083 },
			["Ayvara|shekzeer"] = { 6, 6, -9, 827 },
			["Mythrugun|shekzeer"] = { 6, 6, -9, 827 },
			["Brazqr|shekzeer"] = { 7, 4, 36, 880 },
			["Commitment|shekzeer"] = { 5, 6, -34, 852 },
			["Suenelos|shekzeer"] = { 5, 6, -12, 846 },
			["Dóris|ook-ook"] = { 5, 5, 16, 774 },
			["Hexencheriff|garalon"] = { 1, 9, -52, 770 },
			["Ineo|shekzeer"] = { 2, 7, -20, 789 },
			["Kakalocko|shekzeer"] = { 4, 5, 16, 32 },
			["Orestis|norushen"] = { 3, 6, -9, 1007 },
			["Skyráw|shekzeer"] = { 3, 6, -43, 1007 },
			["Drumåndbåss|shekzeer"] = { 2, 6, -40, 919 },
			["Frannkytv|shekzeer"] = { 5, 3, 101, 836 },
			["Тнэш|flamegor"] = { 2, 6, -40, 918 },
			["Bachna|shekzeer"] = { 2, 5, 12, 985 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 729 },
			["Crazyskill|shekzeer"] = { 7, 0, 12, 1213 },
			["Lúná|ook-ook"] = { 0, 7, -38, 836 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 647 },
			["Smashbangz|shekzeer"] = { 5, 2, 38, 872 },
			["Wutàngclan|ook-ook"] = { 5, 2, 33, 775 },
			["Сочныиочень|flamegor"] = { 4, 3, 0, 1002 },
			["Эрмантраутх|flamegor"] = { 4, 3, -2, 827 },
			["Marlkx|shekzeer"] = { 2, 3, -12, 1088 },
			["Mbäppé|auberdine"] = { 2, 3, 43, 1001 },
			["Betix|shekzeer"] = { 3, 1, 31, 887 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 696 },
			["Ithildrin|mirage-raceway"] = { 3, 1, 19, 827 },
			["Jrabbit|shekzeer"] = { 2, 2, 16, 1355 },
			["Liajin|shekzeer"] = { 4, 0, 26, 1363 },
			["Sangore|auberdine"] = { 0, 4, -11, 1354 },
			["Shockpowé|shekzeer"] = { 1, 3, -4, 1029 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 695 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 647 },
			["Idontflinch|garalon"] = { 1, 2, -26, 827 },
			["Kennyk|shekzeer"] = { 0, 3, -14, 1209 },
			["Nightstream|hoptallus"] = { 2, 1, 9, 1007 },
			["Rodnichek|shekzeer"] = { 3, 0, 15, 1196 },
			["Salawatgetir|garalon"] = { 2, 1, 16, 827 },
			["Talbyfirst|shekzeer"] = { 1, 2, 18, 831 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1355 },
			["Coldcofeesux|shekzeer"] = { 0, 2, -15, 1007 },
			["Derxibro|shekzeer"] = { 1, 0, 9, 1173 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 763 },
			["Stopfear|shekzeer"] = { 0, 1, 0, 807 },
			["Wasabî|auberdine"] = { 0, 1, -9, 762 },
			["Zhili|hoptallus"] = { 0, 1, -8, 1007 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 8, 11, 766, 1295 },
			["Atamal|shekzeer"] = { 9, 0, 53, 1397 },
			["Gnomidge|hoptallus"] = { 9, 0, 46, 1436 },
			["Melatonin|everlook"] = { 9, 0, 41, 1436 },
			["Missgrip|sulfuron"] = { 0, 9, 0, 1367 },
			["Голмаш|flamegor"] = { 0, 9, -14, 1367 },
			["Skorpiys|norushen"] = { 7, 0, 37, 1 },
			["Derxibro|shekzeer"] = { 6, 0, 45, 1270 },
			["Savexx|shekzeer"] = { 6, 0, 45, 1258 },
			["Crazyskill|shekzeer"] = { 2, 3, 192, 1213 },
			["Rodnichekx|shekzeer"] = { 2, 3, 192, 1293 },
			["Therealfq|shekzeer"] = { 4, 0, 16, 1269 },
			["Павлорион|flamegor"] = { 1, 3, 20, 1282 },
			["Цианидвектор|flamegor"] = { 1, 3, 22, 1283 },
			["Cendriier|auberdine"] = { 2, 0, 192, 1239 },
			["Çeiçei|auberdine"] = { 0, 1, -19, 1367 },
			["Shockpowerjk|shekzeer"] = { 0, 1, 0, 1367 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 1 },
			["Фкю|flamegor"] = { 0, 1, -14, 1367 },
		},
	},
}

