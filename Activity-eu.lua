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
	built = 1796713230,
	builtText = "2026-12-08 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 437 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 445 },
			["Savexx|shekzeer"] = { 11, 12, 35, 441 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 525 },
			["Kobra|shekzeer"] = { 10, 12, 34, 520 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 564 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 642 },
			["Ivonsa|garalon"] = { 12, 6, 26, 511 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 585 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 581 },
			["Snairip|shekzeer"] = { 2, 10, 25, 548 },
			["Batix|shekzeer"] = { 3, 6, 9, 468 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 468 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 594 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 468 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 445 },
			["Syncix|everlook"] = { 2, 6, -56, 638 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 530 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 658 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 530 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 608 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 512 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 546 },
			["Idontflinch|garalon"] = { 2, 1, 10, 468 },
			["Ineo|shekzeer"] = { 3, 0, 34, 648 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 468 },
			["Xasos|mirage-raceway"] = { 3, 0, 57, 648 },
			["Zhili|hoptallus"] = { 0, 3, -18, 468 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 540 },
			["Tenex|norushen"] = { 0, 2, -10, 583 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 468 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 498 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 11, 9, 232, 468 },
			["Savexx|shekzeer"] = { 11, 3, 31, 545 },
			["Ineo|shekzeer"] = { 1, 12, 96, 468 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 534 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 546 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 628 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 576 },
			["Kream|shekzeer"] = { 0, 3, 0, 713 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 545 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 516 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 546 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 437 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 445 },
			["Savexx|shekzeer"] = { 11, 12, 35, 441 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 525 },
			["Kobra|shekzeer"] = { 10, 12, 34, 520 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 564 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 642 },
			["Ivonsa|garalon"] = { 12, 6, 26, 511 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 585 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 581 },
			["Snairip|shekzeer"] = { 2, 10, 25, 548 },
			["Ineo|shekzeer"] = { 4, 7, 12, 648 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 648 },
			["Momeny|norushen"] = { 7, 3, 20, 828 },
			["Zerback|norushen"] = { 7, 3, 14, 828 },
			["Batix|shekzeer"] = { 3, 6, 9, 468 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 468 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 594 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 468 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 445 },
			["Syncix|everlook"] = { 2, 6, -56, 638 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 530 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 658 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 530 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 608 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 512 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 734 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 546 },
			["Idontflinch|garalon"] = { 2, 1, 10, 468 },
			["Kream|shekzeer"] = { 3, 0, 33, 828 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 468 },
			["Zhili|hoptallus"] = { 0, 3, -18, 468 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 842 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 743 },
			["Flárin|shekzeer"] = { 2, 0, 10, 737 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 540 },
			["Tenex|norushen"] = { 0, 2, -10, 583 },
			["Flárín|shekzeer"] = { 1, 0, 8, 764 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 468 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 498 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 725 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 468 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 800 },
			["Ineo|shekzeer"] = { 4, 13, 381, 468 },
			["Kream|shekzeer"] = { 8, 9, 768, 713 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 534 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 786 },
			["Savexx|shekzeer"] = { 11, 3, 31, 545 },
			["Batix|shekzeer"] = { 6, 7, 110, 776 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 859 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 546 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 628 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 576 },
			["Bulba|auberdine"] = { 0, 5, 0, 909 },
			["Tamr|auberdine"] = { 0, 3, 0, 908 },
			["Ceendare|auberdine"] = { 0, 2, 0, 985 },
			["Cendriier|auberdine"] = { 0, 2, 0, 969 },
			["Sangore|auberdine"] = { 0, 2, 0, 985 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 545 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 516 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 546 },
		},
	},
}

