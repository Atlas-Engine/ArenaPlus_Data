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
	built = 1797908362,
	builtText = "2026-12-21 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 10, 10, 12, 302 },
			["Shadøwsfall|thunderstrike"] = { 10, 10, 12, 306 },
			["Koeter|spineshatter"] = { 10, 4, 20, 316 },
			["Tamár|spineshatter"] = { 10, 4, 22, 314 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 231 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 297 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 296 },
			["Quernx|spineshatter"] = { 6, 4, -16, 305 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 304 },
			["Forksache|spineshatter"] = { 4, 3, 25, 321 },
			["Flindy|spineshatter"] = { 1, 5, -85, 225 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 289 },
			["Primár|spineshatter"] = { 3, 1, 10, 289 },
			["Skullords|spineshatter"] = { 2, 2, 1, 350 },
			["Nosoxx|thunderstrike"] = { 2, 1, 8, 314 },
			["Nennx|spineshatter"] = { 1, 1, 0, 320 },
			["Qusy|spineshatter"] = { 1, 1, -12, 225 },
			["Instantv|spineshatter"] = { 1, 0, 6, 304 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 407 },
			["Skullords|spineshatter"] = { 15, 12, 78, 350 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 302 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 306 },
			["Mblol|spineshatter"] = { 11, 10, -32, 405 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 477 },
			["Koeter|spineshatter"] = { 14, 4, 40, 316 },
			["Tamár|spineshatter"] = { 14, 4, 43, 314 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 421 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 371 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 362 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 231 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 297 },
			["Forksache|spineshatter"] = { 6, 5, 22, 321 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 525 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 296 },
			["Nennx|spineshatter"] = { 6, 5, 20, 320 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 314 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 432 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 524 },
			["Öt|spineshatter"] = { 5, 5, -22, 528 },
			["Quernx|spineshatter"] = { 6, 4, -16, 305 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 304 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 532 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 386 },
			["Qusy|spineshatter"] = { 4, 4, -33, 225 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 382 },
			["Flindy|spineshatter"] = { 1, 5, -85, 225 },
			["Malté|spineshatter"] = { 4, 1, -5, 405 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 541 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 289 },
			["Neepz|spineshatter"] = { 4, 0, 18, 687 },
			["Primár|spineshatter"] = { 3, 1, 10, 289 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 687 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 456 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 456 },
			["Syztem|spineshatter"] = { 3, 0, 12, 506 },
			["Instantv|spineshatter"] = { 1, 0, 6, 304 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 407 },
			["Skullords|spineshatter"] = { 15, 12, 78, 350 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 302 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 306 },
			["Mblol|spineshatter"] = { 11, 10, -32, 405 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 477 },
			["Koeter|spineshatter"] = { 14, 4, 40, 316 },
			["Tamár|spineshatter"] = { 14, 4, 43, 314 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 421 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 371 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 362 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 231 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 297 },
			["Forksache|spineshatter"] = { 6, 5, 22, 321 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 525 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 296 },
			["Nennx|spineshatter"] = { 6, 5, 20, 320 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 314 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 432 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 524 },
			["Öt|spineshatter"] = { 5, 5, -22, 528 },
			["Quernx|spineshatter"] = { 6, 4, -16, 305 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 304 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 532 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 386 },
			["Qusy|spineshatter"] = { 4, 4, -33, 225 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 382 },
			["Flindy|spineshatter"] = { 1, 5, -85, 225 },
			["Malté|spineshatter"] = { 4, 1, -5, 405 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 541 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 289 },
			["Neepz|spineshatter"] = { 4, 0, 18, 687 },
			["Primár|spineshatter"] = { 3, 1, 10, 289 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 687 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 456 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 456 },
			["Syztem|spineshatter"] = { 3, 0, 12, 506 },
			["Instantv|spineshatter"] = { 1, 0, 6, 304 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 225 },
		},
	},
}

