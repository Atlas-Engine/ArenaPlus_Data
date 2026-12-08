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
	built = 1796720427,
	builtText = "2026-12-08 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 121 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 121 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Andysgone|shekzeer"] = { 10, 12, 34, 645 },
			["Jakamaestro|shekzeer"] = { 19, 2, 5, 557 },
			["Kobra|shekzeer"] = { 10, 11, 36, 640 },
			["ßonnießlue|shekzeer"] = { 19, 2, -28, 565 },
			["Ivonsa|garalon"] = { 11, 5, 22, 631 },
			["Вялыйхант|flamegor"] = { 6, 7, 9, 684 },
			["Snairip|shekzeer"] = { 2, 10, 25, 668 },
			["Seaudpurin|shekzeer"] = { 6, 4, 34, 701 },
			["Batix|shekzeer"] = { 3, 6, 9, 587 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 587 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 565 },
			["Brazqrx|shekzeer"] = { 5, 2, 38, 705 },
			["Capcarapkin|shekzeer"] = { 5, 2, 68, 714 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 650 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 650 },
			["Savexx|shekzeer"] = { 0, 6, -33, 561 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 632 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 666 },
			["Idontflinch|garalon"] = { 2, 1, 10, 587 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 659 },
			["Tenex|norushen"] = { 0, 2, -10, 703 },
			["Dardanët|mirage-raceway"] = { 0, 1, -15, 587 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 121 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 587 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 618 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 587 },
			["Zhili|hoptallus"] = { 0, 1, -5, 587 },
		},
		[2] = {
			["Ineo|shekzeer"] = { 1, 12, 96, 587 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 654 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 666 },
			["Savexx|shekzeer"] = { 8, 3, 12, 665 },
			["Frannkytv|shekzeer"] = { 3, 6, 67, 587 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 696 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 664 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 636 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 666 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 557 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 565 },
			["Savexx|shekzeer"] = { 11, 12, 35, 561 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 645 },
			["Kobra|shekzeer"] = { 10, 12, 34, 640 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 684 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 762 },
			["Ivonsa|garalon"] = { 12, 6, 26, 631 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 705 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 701 },
			["Snairip|shekzeer"] = { 2, 10, 25, 668 },
			["Ineo|shekzeer"] = { 4, 7, 12, 767 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 767 },
			["Momeny|norushen"] = { 7, 3, 20, 947 },
			["Zerback|norushen"] = { 7, 3, 14, 947 },
			["Batix|shekzeer"] = { 3, 6, 9, 587 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 587 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 714 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 587 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 565 },
			["Syncix|everlook"] = { 2, 6, -56, 758 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 650 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 778 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 650 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 728 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 632 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 854 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 666 },
			["Idontflinch|garalon"] = { 2, 1, 10, 587 },
			["Kream|shekzeer"] = { 3, 0, 33, 947 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 587 },
			["Zhili|hoptallus"] = { 0, 3, -18, 587 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 962 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 863 },
			["Flárin|shekzeer"] = { 2, 0, 10, 857 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 659 },
			["Tenex|norushen"] = { 0, 2, -10, 703 },
			["Flárín|shekzeer"] = { 1, 0, 8, 884 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 121 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 587 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 618 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 845 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 587 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 920 },
			["Ineo|shekzeer"] = { 4, 13, 381, 587 },
			["Kream|shekzeer"] = { 8, 9, 768, 833 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 654 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 906 },
			["Savexx|shekzeer"] = { 11, 3, 31, 665 },
			["Batix|shekzeer"] = { 6, 7, 110, 896 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 979 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 666 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 748 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 696 },
			["Bulba|auberdine"] = { 0, 5, 0, 1029 },
			["Tamr|auberdine"] = { 0, 3, 0, 1028 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1105 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1089 },
			["Sangore|auberdine"] = { 0, 2, 0, 1105 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 664 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 636 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 666 },
		},
	},
}

