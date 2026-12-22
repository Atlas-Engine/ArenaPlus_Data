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
	built = 1797919162,
	builtText = "2026-12-22 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 587 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 482 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 486 },
			["Skullords|spineshatter"] = { 13, 10, 69, 530 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 657 },
			["Koeter|spineshatter"] = { 14, 4, 40, 496 },
			["Tamár|spineshatter"] = { 14, 4, 43, 494 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 551 },
			["Mblol|spineshatter"] = { 9, 5, 9, 585 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 542 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 411 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 477 },
			["Forksache|spineshatter"] = { 6, 5, 22, 501 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 705 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 476 },
			["Nennx|spineshatter"] = { 6, 5, 20, 500 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 494 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 612 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 704 },
			["Öt|spineshatter"] = { 5, 5, -22, 708 },
			["Quernx|spineshatter"] = { 6, 4, -16, 485 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 484 },
			["Thadoraa|spineshatter"] = { 6, 4, 13, 601 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 712 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 566 },
			["Qusy|spineshatter"] = { 4, 4, -33, 405 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 562 },
			["Flindy|spineshatter"] = { 1, 5, -85, 405 },
			["Malté|spineshatter"] = { 4, 1, -5, 585 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 469 },
			["Primár|spineshatter"] = { 3, 1, 10, 469 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 636 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 636 },
			["Syztem|spineshatter"] = { 3, 0, 12, 686 },
			["Instantv|spineshatter"] = { 1, 0, 6, 484 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 587 },
			["Skullords|spineshatter"] = { 15, 12, 78, 530 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 482 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 486 },
			["Mblol|spineshatter"] = { 11, 10, -32, 585 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 657 },
			["Koeter|spineshatter"] = { 14, 4, 40, 496 },
			["Tamár|spineshatter"] = { 14, 4, 43, 494 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 601 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 551 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 542 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 411 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 477 },
			["Forksache|spineshatter"] = { 6, 5, 22, 501 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 705 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 476 },
			["Nennx|spineshatter"] = { 6, 5, 20, 500 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 494 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 612 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 704 },
			["Öt|spineshatter"] = { 5, 5, -22, 708 },
			["Quernx|spineshatter"] = { 6, 4, -16, 485 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 484 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 712 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 566 },
			["Qusy|spineshatter"] = { 4, 4, -33, 405 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 562 },
			["Flindy|spineshatter"] = { 1, 5, -85, 405 },
			["Malté|spineshatter"] = { 4, 1, -5, 585 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 721 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 469 },
			["Neepz|spineshatter"] = { 4, 0, 18, 867 },
			["Primár|spineshatter"] = { 3, 1, 10, 469 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 867 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 636 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 636 },
			["Syztem|spineshatter"] = { 3, 0, 12, 686 },
			["Instantv|spineshatter"] = { 1, 0, 6, 484 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 405 },
		},
	},
}

