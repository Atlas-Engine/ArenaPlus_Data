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
	built = 1796706036,
	builtText = "2026-12-08 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 19, 2, 5, 317 },
			["Batix|shekzeer"] = { 3, 6, 9, 348 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 348 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 325 },
			["Savexx|shekzeer"] = { 0, 5, -29, 321 },
			["ßonnießlue|shekzeer"] = { 4, 0, 0, 325 },
			["Idontflinch|garalon"] = { 2, 1, 10, 348 },
			["Dardanët|mirage-raceway"] = { 0, 1, -15, 348 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 348 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 348 },
			["Zhili|hoptallus"] = { 0, 1, -5, 348 },
		},
		[2] = {
			["Ineo|shekzeer"] = { 1, 12, 96, 348 },
			["Frannkytv|shekzeer"] = { 3, 6, 67, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 317 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 325 },
			["Savexx|shekzeer"] = { 11, 12, 35, 321 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 405 },
			["Kobra|shekzeer"] = { 10, 12, 34, 400 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 444 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 522 },
			["Ivonsa|garalon"] = { 12, 6, 26, 391 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 465 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 461 },
			["Snairip|shekzeer"] = { 2, 10, 25, 428 },
			["Ineo|shekzeer"] = { 4, 7, 12, 528 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 528 },
			["Momeny|norushen"] = { 7, 3, 20, 708 },
			["Zerback|norushen"] = { 7, 3, 14, 708 },
			["Batix|shekzeer"] = { 3, 6, 9, 348 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 348 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 474 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 348 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 325 },
			["Syncix|everlook"] = { 2, 6, -56, 518 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 410 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 539 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 411 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 488 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 392 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 615 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 426 },
			["Idontflinch|garalon"] = { 2, 1, 10, 348 },
			["Kream|shekzeer"] = { 3, 0, 33, 708 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 348 },
			["Zhili|hoptallus"] = { 0, 3, -18, 348 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 623 },
			["Flárin|shekzeer"] = { 2, 0, 10, 617 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 420 },
			["Tenex|norushen"] = { 0, 2, -10, 463 },
			["Flárín|shekzeer"] = { 1, 0, 8, 644 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 348 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 378 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 605 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 348 },
			["Ineo|shekzeer"] = { 4, 13, 381, 348 },
			["Kream|shekzeer"] = { 8, 9, 768, 594 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 414 },
			["Savexx|shekzeer"] = { 11, 3, 31, 425 },
			["Batix|shekzeer"] = { 6, 7, 110, 656 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 426 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 508 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 456 },
			["ßenimãru|shekzeer"] = { 3, 0, 143, 667 },
			["Цианидвектор|flamegor"] = { 0, 2, 0, 680 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 425 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 396 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 426 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 317 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 325 },
			["Savexx|shekzeer"] = { 11, 12, 35, 321 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 405 },
			["Kobra|shekzeer"] = { 10, 12, 34, 400 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 444 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 522 },
			["Ivonsa|garalon"] = { 12, 6, 26, 391 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 465 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 461 },
			["Snairip|shekzeer"] = { 2, 10, 25, 428 },
			["Ineo|shekzeer"] = { 4, 7, 12, 528 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 528 },
			["Momeny|norushen"] = { 7, 3, 20, 708 },
			["Zerback|norushen"] = { 7, 3, 14, 708 },
			["Batix|shekzeer"] = { 3, 6, 9, 348 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 348 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 474 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 348 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 325 },
			["Syncix|everlook"] = { 2, 6, -56, 518 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 410 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 539 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 411 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 488 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 392 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 615 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 426 },
			["Idontflinch|garalon"] = { 2, 1, 10, 348 },
			["Kream|shekzeer"] = { 3, 0, 33, 708 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 348 },
			["Zhili|hoptallus"] = { 0, 3, -18, 348 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 722 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 623 },
			["Flárin|shekzeer"] = { 2, 0, 10, 617 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 420 },
			["Tenex|norushen"] = { 0, 2, -10, 463 },
			["Flárín|shekzeer"] = { 1, 0, 8, 644 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 348 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 378 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 605 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 348 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 680 },
			["Ineo|shekzeer"] = { 4, 13, 381, 348 },
			["Kream|shekzeer"] = { 8, 9, 768, 594 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 414 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 667 },
			["Savexx|shekzeer"] = { 11, 3, 31, 425 },
			["Batix|shekzeer"] = { 6, 7, 110, 656 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 739 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 426 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 508 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 456 },
			["Bulba|auberdine"] = { 0, 5, 0, 789 },
			["Tamr|auberdine"] = { 0, 3, 0, 788 },
			["Ceendare|auberdine"] = { 0, 2, 0, 865 },
			["Cendriier|auberdine"] = { 0, 2, 0, 849 },
			["Sangore|auberdine"] = { 0, 2, 0, 865 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 425 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 396 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 426 },
		},
	},
}

