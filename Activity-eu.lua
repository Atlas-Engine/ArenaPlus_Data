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
	built = 1797321623,
	builtText = "2026-12-15 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 347 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 452 },
			["Madaurmada|shekzeer"] = { 12, 8, -22, 347 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 527 },
			["Kobra|shekzeer"] = { 8, 11, 20, 527 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 442 },
			["Challedge|garalon"] = { 7, 11, 4, 580 },
			["Elimia|garalon"] = { 7, 11, 4, 577 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 688 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 512 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 677 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 507 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 347 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 400 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 405 },
			["Brazqrx|shekzeer"] = { 3, 5, -25, 569 },
			["Savexx|shekzeer"] = { 4, 4, 26, 368 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 614 },
			["Commitment|shekzeer"] = { 2, 4, -23, 613 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 423 },
			["Lîllyputaner|everlook"] = { 2, 4, -18, 587 },
			["Sofear|everlook"] = { 4, 2, 40, 410 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 446 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 676 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 645 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 645 },
			["Aereus|shekzeer"] = { 4, 0, 27, 424 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 707 },
			["Rodnichek|shekzeer"] = { 1, 2, 17, 631 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 532 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 527 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 717 },
			["Karnex|shekzeer"] = { 1, 1, -8, 707 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 716 },
			["Rp|shekzeer"] = { 0, 2, -7, 644 },
			["Satåna|shekzeer"] = { 1, 1, -16, 387 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 404 },
			["Bláázé|everlook"] = { 0, 1, -3, 674 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 672 },
			["Kream|shekzeer"] = { 0, 1, -4, 414 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 508 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 510 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 471 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 347 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 452 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 442 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 527 },
			["Kobra|shekzeer"] = { 8, 11, 20, 527 },
			["Challedge|garalon"] = { 7, 11, 4, 580 },
			["Elimia|garalon"] = { 7, 11, 4, 577 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 631 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 688 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 512 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 677 },
			["Betix|shekzeer"] = { 1, 12, -33, 772 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 507 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 347 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 569 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 400 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 405 },
			["Savexx|shekzeer"] = { 4, 4, 26, 368 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 587 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 614 },
			["Commitment|shekzeer"] = { 2, 4, -23, 613 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 423 },
			["Sofear|everlook"] = { 4, 2, 40, 410 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 446 },
			["Ivonsa|garalon"] = { 3, 2, 9, 805 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 676 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 645 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 645 },
			["Aereus|shekzeer"] = { 4, 0, 27, 424 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 707 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 836 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 532 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 527 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 887 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 717 },
			["Karnex|shekzeer"] = { 1, 1, -8, 707 },
			["Marlk|shekzeer"] = { 1, 1, -7, 944 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 716 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1067 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1181 },
			["Rp|shekzeer"] = { 0, 2, -7, 644 },
			["Satåna|shekzeer"] = { 1, 1, -16, 387 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 404 },
			["Bláázé|everlook"] = { 0, 1, -3, 674 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 672 },
			["Kream|shekzeer"] = { 0, 1, -4, 414 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 508 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 510 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 727 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 471 },
		},
	},
}

