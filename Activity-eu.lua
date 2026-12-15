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
	built = 1797318024,
	builtText = "2026-12-15 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 340 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 345 },
			["Savexx|shekzeer"] = { 4, 4, 26, 308 },
			["Sofear|everlook"] = { 4, 2, 40, 350 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 287 },
			["Satåna|shekzeer"] = { 1, 1, -16, 327 },
			["Kream|shekzeer"] = { 0, 1, -4, 354 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 287 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 2, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 392 },
			["Madaurmada|shekzeer"] = { 12, 8, -22, 287 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 467 },
			["Kobra|shekzeer"] = { 8, 11, 20, 467 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 382 },
			["Challedge|garalon"] = { 7, 11, 4, 520 },
			["Elimia|garalon"] = { 7, 11, 4, 517 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 628 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 452 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 617 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 447 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 287 },
			["Rodnichek|shekzeer"] = { 1, 11, -21, 571 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 340 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 345 },
			["Betix|shekzeer"] = { 0, 9, -43, 712 },
			["Brazqrx|shekzeer"] = { 3, 5, -25, 509 },
			["Savexx|shekzeer"] = { 4, 4, 26, 308 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 527 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 554 },
			["Commitment|shekzeer"] = { 2, 4, -23, 553 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 363 },
			["Sofear|everlook"] = { 4, 2, 40, 350 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 386 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 616 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 585 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 585 },
			["Aereus|shekzeer"] = { 4, 0, 27, 364 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 647 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 472 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 467 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 657 },
			["Karnex|shekzeer"] = { 1, 1, -8, 647 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 656 },
			["Rp|shekzeer"] = { 0, 2, -7, 584 },
			["Satåna|shekzeer"] = { 1, 1, -16, 327 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 344 },
			["Bláázé|everlook"] = { 0, 1, -3, 614 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 612 },
			["Kream|shekzeer"] = { 0, 1, -4, 354 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 448 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 450 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 667 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 411 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 287 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 392 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 382 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 467 },
			["Kobra|shekzeer"] = { 8, 11, 20, 467 },
			["Challedge|garalon"] = { 7, 11, 4, 520 },
			["Elimia|garalon"] = { 7, 11, 4, 517 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 571 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 628 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 452 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 617 },
			["Betix|shekzeer"] = { 1, 12, -33, 712 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 447 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 287 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 509 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 340 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 345 },
			["Savexx|shekzeer"] = { 4, 4, 26, 308 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 527 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 554 },
			["Commitment|shekzeer"] = { 2, 4, -23, 553 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 363 },
			["Sofear|everlook"] = { 4, 2, 40, 350 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 386 },
			["Ivonsa|garalon"] = { 3, 2, 9, 745 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 616 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 585 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 585 },
			["Aereus|shekzeer"] = { 4, 0, 27, 364 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 647 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 777 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 472 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 467 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 827 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 657 },
			["Karnex|shekzeer"] = { 1, 1, -8, 647 },
			["Marlk|shekzeer"] = { 1, 1, -7, 884 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 656 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1007 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1122 },
			["Rp|shekzeer"] = { 0, 2, -7, 584 },
			["Satåna|shekzeer"] = { 1, 1, -16, 327 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 344 },
			["Bláázé|everlook"] = { 0, 1, -3, 614 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 612 },
			["Kream|shekzeer"] = { 0, 1, -4, 354 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 448 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 450 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 667 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 411 },
		},
	},
}

