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
	built = 1797314423,
	builtText = "2026-12-15 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 280 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 285 },
			["Savexx|shekzeer"] = { 4, 4, 26, 248 },
			["Sofear|everlook"] = { 4, 2, 40, 290 },
			["Biggestegoeu|shekzeer"] = { 3, 0, 10, 332 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 227 },
			["Yhwatch|shekzeer"] = { 3, 0, 9, 322 },
			["Aereus|shekzeer"] = { 2, 0, 19, 304 },
			["Frannkytv|shekzeer"] = { 0, 2, -6, 326 },
			["Királyfickó|shekzeer"] = { 2, 0, 19, 303 },
			["Satåna|shekzeer"] = { 1, 1, -16, 267 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 284 },
			["Kream|shekzeer"] = { 0, 1, -4, 294 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 227 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 332 },
			["Madaurmada|shekzeer"] = { 12, 8, -22, 227 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 407 },
			["Kobra|shekzeer"] = { 8, 11, 20, 407 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 322 },
			["Challedge|garalon"] = { 7, 11, 4, 460 },
			["Elimia|garalon"] = { 7, 11, 4, 457 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 568 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 392 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 557 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 387 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 227 },
			["Rodnichek|shekzeer"] = { 1, 11, -21, 511 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 280 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 285 },
			["Betix|shekzeer"] = { 0, 9, -43, 652 },
			["Brazqrx|shekzeer"] = { 3, 5, -25, 449 },
			["Savexx|shekzeer"] = { 4, 4, 26, 248 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 467 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 494 },
			["Commitment|shekzeer"] = { 2, 4, -23, 493 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 303 },
			["Sofear|everlook"] = { 4, 2, 40, 290 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 326 },
			["Ivonsa|garalon"] = { 3, 2, 9, 685 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 556 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 525 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 525 },
			["Aereus|shekzeer"] = { 4, 0, 27, 304 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 587 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 716 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 412 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 407 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 597 },
			["Karnex|shekzeer"] = { 1, 1, -8, 587 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 596 },
			["Rp|shekzeer"] = { 0, 2, -7, 524 },
			["Satåna|shekzeer"] = { 1, 1, -16, 267 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 284 },
			["Bláázé|everlook"] = { 0, 1, -3, 554 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 552 },
			["Kream|shekzeer"] = { 0, 1, -4, 294 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 388 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 390 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 607 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 351 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 227 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 332 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 322 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 407 },
			["Kobra|shekzeer"] = { 8, 11, 20, 407 },
			["Challedge|garalon"] = { 7, 11, 4, 460 },
			["Elimia|garalon"] = { 7, 11, 4, 457 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 511 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 568 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 392 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 557 },
			["Betix|shekzeer"] = { 1, 12, -33, 652 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 387 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 227 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 449 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 280 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 285 },
			["Savexx|shekzeer"] = { 4, 4, 26, 248 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 467 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 494 },
			["Commitment|shekzeer"] = { 2, 4, -23, 493 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 303 },
			["Sofear|everlook"] = { 4, 2, 40, 290 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 326 },
			["Ivonsa|garalon"] = { 3, 2, 9, 685 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 556 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 525 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 525 },
			["Aereus|shekzeer"] = { 4, 0, 27, 304 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 587 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 716 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 412 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 407 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 767 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 597 },
			["Karnex|shekzeer"] = { 1, 1, -8, 587 },
			["Marlk|shekzeer"] = { 1, 1, -7, 824 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 596 },
			["Mistone|shekzeer"] = { 0, 2, 0, 947 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1061 },
			["Rp|shekzeer"] = { 0, 2, -7, 524 },
			["Satåna|shekzeer"] = { 1, 1, -16, 267 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 284 },
			["Bláázé|everlook"] = { 0, 1, -3, 554 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 552 },
			["Kream|shekzeer"] = { 0, 1, -4, 294 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 388 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 390 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 607 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 351 },
		},
	},
}

