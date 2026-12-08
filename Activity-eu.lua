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
	built = 1796716856,
	builtText = "2026-12-08 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 61 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 61 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 498 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 506 },
			["Savexx|shekzeer"] = { 11, 12, 35, 501 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 586 },
			["Kobra|shekzeer"] = { 10, 12, 34, 581 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 624 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 703 },
			["Ivonsa|garalon"] = { 12, 6, 26, 572 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 645 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 641 },
			["Snairip|shekzeer"] = { 2, 10, 25, 608 },
			["Batix|shekzeer"] = { 3, 6, 9, 528 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 528 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 654 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 528 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 506 },
			["Syncix|everlook"] = { 2, 6, -56, 698 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 590 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 719 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 591 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 668 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 572 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 607 },
			["Idontflinch|garalon"] = { 2, 1, 10, 528 },
			["Ineo|shekzeer"] = { 3, 0, 34, 708 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 528 },
			["Xasos|mirage-raceway"] = { 3, 0, 57, 708 },
			["Zhili|hoptallus"] = { 0, 3, -18, 528 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 600 },
			["Tenex|norushen"] = { 0, 2, -10, 643 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 61 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 528 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 558 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 11, 9, 232, 528 },
			["Savexx|shekzeer"] = { 11, 3, 31, 605 },
			["Ineo|shekzeer"] = { 1, 12, 96, 528 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 595 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 607 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 688 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 637 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 605 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 576 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 606 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 498 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 506 },
			["Savexx|shekzeer"] = { 11, 12, 35, 501 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 586 },
			["Kobra|shekzeer"] = { 10, 12, 34, 581 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 624 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 703 },
			["Ivonsa|garalon"] = { 12, 6, 26, 572 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 645 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 641 },
			["Snairip|shekzeer"] = { 2, 10, 25, 608 },
			["Ineo|shekzeer"] = { 4, 7, 12, 708 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 708 },
			["Momeny|norushen"] = { 7, 3, 20, 888 },
			["Zerback|norushen"] = { 7, 3, 14, 888 },
			["Batix|shekzeer"] = { 3, 6, 9, 528 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 528 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 654 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 528 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 506 },
			["Syncix|everlook"] = { 2, 6, -56, 698 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 590 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 719 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 591 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 668 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 572 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 795 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 607 },
			["Idontflinch|garalon"] = { 2, 1, 10, 528 },
			["Kream|shekzeer"] = { 3, 0, 33, 888 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 528 },
			["Zhili|hoptallus"] = { 0, 3, -18, 528 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 902 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 803 },
			["Flárin|shekzeer"] = { 2, 0, 10, 798 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 600 },
			["Tenex|norushen"] = { 0, 2, -10, 643 },
			["Flárín|shekzeer"] = { 1, 0, 8, 824 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 61 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 528 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 558 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 785 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 528 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 860 },
			["Ineo|shekzeer"] = { 4, 13, 381, 528 },
			["Kream|shekzeer"] = { 8, 9, 768, 774 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 595 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 847 },
			["Savexx|shekzeer"] = { 11, 3, 31, 605 },
			["Batix|shekzeer"] = { 6, 7, 110, 836 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 919 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 607 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 688 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 637 },
			["Bulba|auberdine"] = { 0, 5, 0, 969 },
			["Tamr|auberdine"] = { 0, 3, 0, 969 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1045 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1029 },
			["Sangore|auberdine"] = { 0, 2, 0, 1046 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 605 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 576 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 606 },
		},
	},
}

