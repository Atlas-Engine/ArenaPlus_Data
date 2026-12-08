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
	built = 1796727628,
	builtText = "2026-12-08 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 241 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 19, 2, 5, 677 },
			["Batix|shekzeer"] = { 3, 6, 9, 707 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 707 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 685 },
			["Savexx|shekzeer"] = { 0, 5, -29, 681 },
			["ßonnießlue|shekzeer"] = { 4, 0, 0, 685 },
			["Idontflinch|garalon"] = { 2, 1, 10, 707 },
			["Dardanët|mirage-raceway"] = { 0, 1, -15, 707 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 241 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 707 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 707 },
			["Zhili|hoptallus"] = { 0, 1, -5, 707 },
		},
		[2] = {
			["Ineo|shekzeer"] = { 1, 12, 96, 707 },
			["Frannkytv|shekzeer"] = { 3, 6, 67, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 677 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 685 },
			["Savexx|shekzeer"] = { 11, 12, 35, 681 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 765 },
			["Kobra|shekzeer"] = { 10, 12, 34, 760 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 804 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 882 },
			["Ivonsa|garalon"] = { 12, 6, 26, 751 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 825 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 821 },
			["Snairip|shekzeer"] = { 2, 10, 25, 788 },
			["Ineo|shekzeer"] = { 4, 7, 12, 887 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 887 },
			["Momeny|norushen"] = { 7, 3, 20, 1067 },
			["Zerback|norushen"] = { 7, 3, 14, 1067 },
			["Batix|shekzeer"] = { 3, 6, 9, 707 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 707 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 834 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 707 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 685 },
			["Syncix|everlook"] = { 2, 6, -56, 878 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 770 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 898 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 770 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 848 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 752 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 974 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 786 },
			["Idontflinch|garalon"] = { 2, 1, 10, 707 },
			["Kream|shekzeer"] = { 3, 0, 33, 1067 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 707 },
			["Zhili|hoptallus"] = { 0, 3, -18, 707 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1082 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 983 },
			["Flárin|shekzeer"] = { 2, 0, 10, 977 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 780 },
			["Tenex|norushen"] = { 0, 2, -10, 823 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1004 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 241 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 707 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 738 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 965 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 707 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 1040 },
			["Ineo|shekzeer"] = { 4, 13, 381, 707 },
			["Kream|shekzeer"] = { 8, 9, 768, 953 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 774 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 1026 },
			["Savexx|shekzeer"] = { 11, 3, 31, 785 },
			["Batix|shekzeer"] = { 6, 7, 110, 1016 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1099 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 786 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 868 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 816 },
			["Bulba|auberdine"] = { 0, 5, 0, 1149 },
			["Tamr|auberdine"] = { 0, 3, 0, 1148 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1225 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1209 },
			["Sangore|auberdine"] = { 0, 2, 0, 1225 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 784 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 756 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 786 },
		},
	},
}

