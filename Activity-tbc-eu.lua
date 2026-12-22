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
	built = 1797922759,
	builtText = "2026-12-22 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 647 },
			["Ellilol|thunderstrike"] = { 10, 14, -48, 542 },
			["Skullords|spineshatter"] = { 13, 10, 69, 590 },
			["Shadøwsfall|thunderstrike"] = { 10, 12, -17, 545 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 717 },
			["Koeter|spineshatter"] = { 14, 4, 40, 556 },
			["Tamár|spineshatter"] = { 14, 4, 43, 554 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 611 },
			["Mblol|spineshatter"] = { 9, 5, 9, 645 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 602 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 471 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 537 },
			["Forksache|spineshatter"] = { 6, 5, 22, 561 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 536 },
			["Nennx|spineshatter"] = { 6, 5, 20, 560 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 553 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 672 },
			["Quernx|spineshatter"] = { 6, 4, -16, 545 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 544 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 626 },
			["Qusy|spineshatter"] = { 4, 4, -33, 465 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 622 },
			["Thadoraa|spineshatter"] = { 5, 3, 16, 660 },
			["Flindy|spineshatter"] = { 1, 5, -85, 465 },
			["Malté|spineshatter"] = { 4, 1, -5, 645 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 529 },
			["Primár|spineshatter"] = { 3, 1, 10, 529 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 696 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 696 },
			["Instantv|spineshatter"] = { 1, 0, 6, 544 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 647 },
			["Skullords|spineshatter"] = { 15, 12, 78, 590 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 542 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 545 },
			["Mblol|spineshatter"] = { 11, 10, -32, 645 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 717 },
			["Koeter|spineshatter"] = { 14, 4, 40, 556 },
			["Tamár|spineshatter"] = { 14, 4, 43, 554 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 660 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 611 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 602 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 471 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 537 },
			["Forksache|spineshatter"] = { 6, 5, 22, 561 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 765 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 536 },
			["Nennx|spineshatter"] = { 6, 5, 20, 560 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 553 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 672 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 764 },
			["Öt|spineshatter"] = { 5, 5, -22, 768 },
			["Quernx|spineshatter"] = { 6, 4, -16, 545 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 544 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 772 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 626 },
			["Qusy|spineshatter"] = { 4, 4, -33, 465 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 622 },
			["Flindy|spineshatter"] = { 1, 5, -85, 465 },
			["Malté|spineshatter"] = { 4, 1, -5, 645 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 781 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 529 },
			["Neepz|spineshatter"] = { 4, 0, 18, 927 },
			["Primár|spineshatter"] = { 3, 1, 10, 529 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 927 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 696 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 696 },
			["Syztem|spineshatter"] = { 3, 0, 12, 746 },
			["Instantv|spineshatter"] = { 1, 0, 6, 544 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 465 },
		},
	},
}

