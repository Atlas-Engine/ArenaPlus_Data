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
	built = 1796724024,
	builtText = "2026-12-08 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 180 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Andysgone|shekzeer"] = { 10, 12, 34, 705 },
			["Jakamaestro|shekzeer"] = { 19, 2, 5, 617 },
			["Kobra|shekzeer"] = { 10, 11, 36, 700 },
			["ßonnießlue|shekzeer"] = { 19, 2, -28, 625 },
			["Ivonsa|garalon"] = { 11, 5, 22, 691 },
			["Batix|shekzeer"] = { 3, 6, 9, 647 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 647 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 625 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 710 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 710 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 692 },
			["Savexx|shekzeer"] = { 0, 5, -29, 621 },
			["Idontflinch|garalon"] = { 2, 1, 10, 647 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 719 },
			["Dardanët|mirage-raceway"] = { 0, 1, -15, 647 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 180 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 647 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 678 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 647 },
			["Zhili|hoptallus"] = { 0, 1, -5, 647 },
		},
		[2] = {
			["Ineo|shekzeer"] = { 1, 12, 96, 647 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 714 },
			["Frannkytv|shekzeer"] = { 3, 6, 67, 647 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 617 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 625 },
			["Savexx|shekzeer"] = { 11, 12, 35, 621 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 705 },
			["Kobra|shekzeer"] = { 10, 12, 34, 700 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 744 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 822 },
			["Ivonsa|garalon"] = { 12, 6, 26, 691 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 765 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 761 },
			["Snairip|shekzeer"] = { 2, 10, 25, 728 },
			["Ineo|shekzeer"] = { 4, 7, 12, 827 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 827 },
			["Momeny|norushen"] = { 7, 3, 20, 1007 },
			["Zerback|norushen"] = { 7, 3, 14, 1007 },
			["Batix|shekzeer"] = { 3, 6, 9, 647 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 647 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 774 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 647 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 625 },
			["Syncix|everlook"] = { 2, 6, -56, 818 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 710 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 838 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 710 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 787 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 692 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 914 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 726 },
			["Idontflinch|garalon"] = { 2, 1, 10, 647 },
			["Kream|shekzeer"] = { 3, 0, 33, 1007 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 647 },
			["Zhili|hoptallus"] = { 0, 3, -18, 647 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1022 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 922 },
			["Flárin|shekzeer"] = { 2, 0, 10, 917 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 719 },
			["Tenex|norushen"] = { 0, 2, -10, 763 },
			["Flárín|shekzeer"] = { 1, 0, 8, 944 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 180 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 647 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 678 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 905 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 647 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 980 },
			["Ineo|shekzeer"] = { 4, 13, 381, 647 },
			["Kream|shekzeer"] = { 8, 9, 768, 893 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 714 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 966 },
			["Savexx|shekzeer"] = { 11, 3, 31, 725 },
			["Batix|shekzeer"] = { 6, 7, 110, 956 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1039 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 726 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 808 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 756 },
			["Bulba|auberdine"] = { 0, 5, 0, 1089 },
			["Tamr|auberdine"] = { 0, 3, 0, 1088 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1165 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1149 },
			["Sangore|auberdine"] = { 0, 2, 0, 1165 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 724 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 696 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 725 },
		},
	},
}

