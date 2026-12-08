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
	built = 1796709630,
	builtText = "2026-12-08 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 377 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 385 },
			["Savexx|shekzeer"] = { 11, 12, 35, 381 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 465 },
			["Kobra|shekzeer"] = { 10, 12, 34, 460 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 504 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 582 },
			["Ivonsa|garalon"] = { 12, 6, 26, 451 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 525 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 521 },
			["Snairip|shekzeer"] = { 2, 10, 25, 488 },
			["Batix|shekzeer"] = { 3, 6, 9, 408 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 408 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 534 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 408 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 385 },
			["Syncix|everlook"] = { 2, 6, -56, 578 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 470 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 598 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 470 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 548 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 452 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 674 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 486 },
			["Idontflinch|garalon"] = { 2, 1, 10, 408 },
			["Ineo|shekzeer"] = { 3, 0, 34, 588 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 408 },
			["Xasos|mirage-raceway"] = { 3, 0, 57, 588 },
			["Zhili|hoptallus"] = { 0, 3, -18, 408 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 683 },
			["Flárin|shekzeer"] = { 2, 0, 10, 677 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 480 },
			["Tenex|norushen"] = { 0, 2, -10, 523 },
			["Flárín|shekzeer"] = { 1, 0, 8, 704 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 408 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 438 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 665 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 11, 9, 232, 408 },
			["Savexx|shekzeer"] = { 11, 3, 31, 485 },
			["Ineo|shekzeer"] = { 1, 12, 96, 408 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 474 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 486 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 568 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 516 },
			["Kream|shekzeer"] = { 0, 3, 0, 653 },
			["Batix|shekzeer"] = { 0, 1, 0, 716 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 485 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 456 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 486 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 377 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 385 },
			["Savexx|shekzeer"] = { 11, 12, 35, 381 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 465 },
			["Kobra|shekzeer"] = { 10, 12, 34, 460 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 504 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 582 },
			["Ivonsa|garalon"] = { 12, 6, 26, 451 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 525 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 521 },
			["Snairip|shekzeer"] = { 2, 10, 25, 488 },
			["Ineo|shekzeer"] = { 4, 7, 12, 588 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 588 },
			["Momeny|norushen"] = { 7, 3, 20, 768 },
			["Zerback|norushen"] = { 7, 3, 14, 768 },
			["Batix|shekzeer"] = { 3, 6, 9, 408 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 408 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 534 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 408 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 385 },
			["Syncix|everlook"] = { 2, 6, -56, 578 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 470 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 598 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 470 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 548 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 452 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 674 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 486 },
			["Idontflinch|garalon"] = { 2, 1, 10, 408 },
			["Kream|shekzeer"] = { 3, 0, 33, 768 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 408 },
			["Zhili|hoptallus"] = { 0, 3, -18, 408 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 782 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 683 },
			["Flárin|shekzeer"] = { 2, 0, 10, 677 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 480 },
			["Tenex|norushen"] = { 0, 2, -10, 523 },
			["Flárín|shekzeer"] = { 1, 0, 8, 704 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 408 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 438 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 665 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 408 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 740 },
			["Ineo|shekzeer"] = { 4, 13, 381, 408 },
			["Kream|shekzeer"] = { 8, 9, 768, 653 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 474 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 726 },
			["Savexx|shekzeer"] = { 11, 3, 31, 485 },
			["Batix|shekzeer"] = { 6, 7, 110, 716 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 799 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 486 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 568 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 516 },
			["Bulba|auberdine"] = { 0, 5, 0, 849 },
			["Tamr|auberdine"] = { 0, 3, 0, 848 },
			["Ceendare|auberdine"] = { 0, 2, 0, 925 },
			["Cendriier|auberdine"] = { 0, 2, 0, 909 },
			["Sangore|auberdine"] = { 0, 2, 0, 925 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 485 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 456 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 486 },
		},
	},
}

