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
	built = 1797310823,
	builtText = "2026-12-15 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 167 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kobra|shekzeer"] = { 8, 11, 20, 347 },
			["Madaurmada|shekzeer"] = { 11, 7, -20, 167 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 332 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 272 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 327 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 167 },
			["Andysgone|shekzeer"] = { 4, 6, -1, 347 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 220 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 225 },
			["Savexx|shekzeer"] = { 4, 4, 26, 188 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 243 },
			["Sofear|everlook"] = { 4, 2, 40, 230 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 266 },
			["Aereus|shekzeer"] = { 4, 0, 27, 244 },
			["Yhwatch|shekzeer"] = { 4, 0, 16, 262 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 352 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 347 },
			["Satåna|shekzeer"] = { 1, 1, -16, 207 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 224 },
			["Kream|shekzeer"] = { 0, 1, -4, 234 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 328 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 330 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 291 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 272 },
			["Madaurmada|shekzeer"] = { 12, 8, -22, 167 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 347 },
			["Kobra|shekzeer"] = { 8, 11, 20, 347 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 262 },
			["Challedge|garalon"] = { 7, 11, 4, 400 },
			["Elimia|garalon"] = { 7, 11, 4, 397 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 451 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 508 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 332 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 497 },
			["Betix|shekzeer"] = { 1, 12, -33, 592 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 327 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 167 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 220 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 225 },
			["Brazqrx|shekzeer"] = { 3, 5, -25, 389 },
			["Savexx|shekzeer"] = { 4, 4, 26, 188 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 407 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 434 },
			["Commitment|shekzeer"] = { 2, 4, -23, 433 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 243 },
			["Sofear|everlook"] = { 4, 2, 40, 230 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 266 },
			["Ivonsa|garalon"] = { 3, 2, 9, 625 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 496 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 465 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 465 },
			["Aereus|shekzeer"] = { 4, 0, 27, 244 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 527 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 656 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 352 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 347 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 707 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 537 },
			["Karnex|shekzeer"] = { 1, 1, -8, 527 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 536 },
			["Rp|shekzeer"] = { 0, 2, -7, 464 },
			["Satåna|shekzeer"] = { 1, 1, -16, 207 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 224 },
			["Bláázé|everlook"] = { 0, 1, -3, 494 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 492 },
			["Kream|shekzeer"] = { 0, 1, -4, 234 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 328 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 330 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 547 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 291 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 167 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 272 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 262 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 347 },
			["Kobra|shekzeer"] = { 8, 11, 20, 347 },
			["Challedge|garalon"] = { 7, 11, 4, 400 },
			["Elimia|garalon"] = { 7, 11, 4, 397 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 451 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 508 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 332 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 497 },
			["Betix|shekzeer"] = { 1, 12, -33, 592 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 327 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 167 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 389 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 220 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 225 },
			["Savexx|shekzeer"] = { 4, 4, 26, 188 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 407 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 434 },
			["Commitment|shekzeer"] = { 2, 4, -23, 433 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 243 },
			["Sofear|everlook"] = { 4, 2, 40, 230 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 266 },
			["Ivonsa|garalon"] = { 3, 2, 9, 625 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 496 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 465 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 465 },
			["Aereus|shekzeer"] = { 4, 0, 27, 244 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 527 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 656 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 352 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 347 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 707 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 537 },
			["Karnex|shekzeer"] = { 1, 1, -8, 527 },
			["Marlk|shekzeer"] = { 1, 1, -7, 764 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 536 },
			["Mistone|shekzeer"] = { 0, 2, 0, 887 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1001 },
			["Rp|shekzeer"] = { 0, 2, -7, 464 },
			["Satåna|shekzeer"] = { 1, 1, -16, 207 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 224 },
			["Bláázé|everlook"] = { 0, 1, -3, 494 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 492 },
			["Kream|shekzeer"] = { 0, 1, -4, 234 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 328 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 330 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 547 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 291 },
		},
	},
}

