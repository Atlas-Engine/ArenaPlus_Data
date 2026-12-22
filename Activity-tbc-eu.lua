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
	built = 1797915559,
	builtText = "2026-12-21 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Monstr|thunderstrike"] = { 11, 2, 43, 351 },
			["Flindy|spineshatter"] = { 1, 5, -85, 345 },
			["Qusy|spineshatter"] = { 1, 1, -12, 345 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 527 },
			["Skullords|spineshatter"] = { 15, 12, 78, 470 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 422 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 425 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 597 },
			["Koeter|spineshatter"] = { 14, 4, 40, 436 },
			["Tamár|spineshatter"] = { 14, 4, 43, 434 },
			["Mblol|spineshatter"] = { 11, 6, 0, 525 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 540 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 491 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 482 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 351 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 417 },
			["Forksache|spineshatter"] = { 6, 5, 22, 441 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 645 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 416 },
			["Nennx|spineshatter"] = { 6, 5, 20, 440 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 433 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 552 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 644 },
			["Öt|spineshatter"] = { 5, 5, -22, 648 },
			["Quernx|spineshatter"] = { 6, 4, -16, 425 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 424 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 652 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 506 },
			["Qusy|spineshatter"] = { 4, 4, -33, 345 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 502 },
			["Flindy|spineshatter"] = { 1, 5, -85, 345 },
			["Malté|spineshatter"] = { 4, 1, -5, 525 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 661 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 409 },
			["Primár|spineshatter"] = { 3, 1, 10, 409 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 576 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 576 },
			["Syztem|spineshatter"] = { 3, 0, 12, 626 },
			["Instantv|spineshatter"] = { 1, 0, 6, 424 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 527 },
			["Skullords|spineshatter"] = { 15, 12, 78, 470 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 422 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 425 },
			["Mblol|spineshatter"] = { 11, 10, -32, 525 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 597 },
			["Koeter|spineshatter"] = { 14, 4, 40, 436 },
			["Tamár|spineshatter"] = { 14, 4, 43, 434 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 540 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 491 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 482 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 351 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 417 },
			["Forksache|spineshatter"] = { 6, 5, 22, 441 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 645 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 416 },
			["Nennx|spineshatter"] = { 6, 5, 20, 440 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 433 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 552 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 644 },
			["Öt|spineshatter"] = { 5, 5, -22, 648 },
			["Quernx|spineshatter"] = { 6, 4, -16, 425 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 424 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 652 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 506 },
			["Qusy|spineshatter"] = { 4, 4, -33, 345 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 502 },
			["Flindy|spineshatter"] = { 1, 5, -85, 345 },
			["Malté|spineshatter"] = { 4, 1, -5, 525 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 661 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 409 },
			["Neepz|spineshatter"] = { 4, 0, 18, 807 },
			["Primár|spineshatter"] = { 3, 1, 10, 409 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 807 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 576 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 576 },
			["Syztem|spineshatter"] = { 3, 0, 12, 626 },
			["Instantv|spineshatter"] = { 1, 0, 6, 424 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 345 },
		},
	},
}

