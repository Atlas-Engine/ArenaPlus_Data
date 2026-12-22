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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1797911965,
	builtText = "2026-12-21 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Monstr|thunderstrike"] = { 11, 2, 43, 291 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 357 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 356 },
			["Flindy|spineshatter"] = { 1, 5, -85, 285 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 349 },
			["Primár|spineshatter"] = { 3, 1, 10, 349 },
			["Qusy|spineshatter"] = { 1, 1, -12, 285 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 467 },
			["Skullords|spineshatter"] = { 15, 12, 78, 410 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 362 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 366 },
			["Mblol|spineshatter"] = { 11, 10, -32, 465 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 537 },
			["Koeter|spineshatter"] = { 14, 4, 40, 376 },
			["Tamár|spineshatter"] = { 14, 4, 43, 374 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 481 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 431 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 422 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 291 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 357 },
			["Forksache|spineshatter"] = { 6, 5, 22, 381 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 585 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 356 },
			["Nennx|spineshatter"] = { 6, 5, 20, 381 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 374 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 492 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 584 },
			["Öt|spineshatter"] = { 5, 5, -22, 588 },
			["Quernx|spineshatter"] = { 6, 4, -16, 365 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 364 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 592 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 446 },
			["Qusy|spineshatter"] = { 4, 4, -33, 285 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 442 },
			["Flindy|spineshatter"] = { 1, 5, -85, 285 },
			["Malté|spineshatter"] = { 4, 1, -5, 465 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 601 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 349 },
			["Primár|spineshatter"] = { 3, 1, 10, 349 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 516 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 516 },
			["Syztem|spineshatter"] = { 3, 0, 12, 566 },
			["Instantv|spineshatter"] = { 1, 0, 6, 365 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 467 },
			["Skullords|spineshatter"] = { 15, 12, 78, 410 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 362 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 366 },
			["Mblol|spineshatter"] = { 11, 10, -32, 465 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 537 },
			["Koeter|spineshatter"] = { 14, 4, 40, 376 },
			["Tamár|spineshatter"] = { 14, 4, 43, 374 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 481 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 431 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 422 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 291 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 357 },
			["Forksache|spineshatter"] = { 6, 5, 22, 381 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 585 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 356 },
			["Nennx|spineshatter"] = { 6, 5, 20, 381 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 374 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 492 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 584 },
			["Öt|spineshatter"] = { 5, 5, -22, 588 },
			["Quernx|spineshatter"] = { 6, 4, -16, 365 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 364 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 592 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 446 },
			["Qusy|spineshatter"] = { 4, 4, -33, 285 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 442 },
			["Flindy|spineshatter"] = { 1, 5, -85, 285 },
			["Malté|spineshatter"] = { 4, 1, -5, 465 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 601 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 349 },
			["Neepz|spineshatter"] = { 4, 0, 18, 747 },
			["Primár|spineshatter"] = { 3, 1, 10, 349 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 747 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 516 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 516 },
			["Syztem|spineshatter"] = { 3, 0, 12, 566 },
			["Instantv|spineshatter"] = { 1, 0, 6, 365 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 285 },
		},
	},
}

