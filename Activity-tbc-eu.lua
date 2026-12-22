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
	built = 1797904756,
	builtText = "2026-12-21 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Monstr|thunderstrike"] = { 11, 2, 43, 171 },
			["Flindy|spineshatter"] = { 1, 5, -85, 165 },
			["Qusy|spineshatter"] = { 1, 1, -12, 165 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 347 },
			["Skullords|spineshatter"] = { 13, 10, 69, 290 },
			["Ellilol|thunderstrike"] = { 10, 12, -17, 242 },
			["Shadøwsfall|thunderstrike"] = { 10, 12, -17, 245 },
			["Koeter|spineshatter"] = { 14, 4, 40, 256 },
			["Tamár|spineshatter"] = { 14, 4, 43, 254 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 311 },
			["Mblol|spineshatter"] = { 9, 5, 9, 345 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 302 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 171 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 237 },
			["Forksache|spineshatter"] = { 6, 5, 22, 261 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 236 },
			["Nennx|spineshatter"] = { 6, 5, 20, 260 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 253 },
			["Quernx|spineshatter"] = { 6, 4, -16, 245 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 244 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 326 },
			["Qusy|spineshatter"] = { 4, 4, -33, 165 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 322 },
			["Flindy|spineshatter"] = { 1, 5, -85, 165 },
			["Malté|spineshatter"] = { 4, 1, -5, 345 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 229 },
			["Primár|spineshatter"] = { 3, 1, 10, 229 },
			["Instantv|spineshatter"] = { 1, 0, 6, 244 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 347 },
			["Skullords|spineshatter"] = { 15, 12, 78, 290 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 242 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 245 },
			["Mblol|spineshatter"] = { 11, 10, -32, 345 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 417 },
			["Koeter|spineshatter"] = { 14, 4, 40, 256 },
			["Tamár|spineshatter"] = { 14, 4, 43, 254 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 360 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 311 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 302 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 171 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 237 },
			["Forksache|spineshatter"] = { 6, 5, 22, 261 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 465 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 236 },
			["Nennx|spineshatter"] = { 6, 5, 20, 260 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 253 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 372 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 464 },
			["Öt|spineshatter"] = { 5, 5, -22, 468 },
			["Quernx|spineshatter"] = { 6, 4, -16, 245 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 244 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 472 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 326 },
			["Qusy|spineshatter"] = { 4, 4, -33, 165 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 322 },
			["Flindy|spineshatter"] = { 1, 5, -85, 165 },
			["Malté|spineshatter"] = { 4, 1, -5, 345 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 480 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 229 },
			["Neepz|spineshatter"] = { 4, 0, 18, 627 },
			["Primár|spineshatter"] = { 3, 1, 10, 229 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 627 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 396 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 396 },
			["Syztem|spineshatter"] = { 3, 0, 12, 446 },
			["Instantv|spineshatter"] = { 1, 0, 6, 244 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 347 },
			["Skullords|spineshatter"] = { 15, 12, 78, 290 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 242 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 245 },
			["Mblol|spineshatter"] = { 11, 10, -32, 345 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 417 },
			["Koeter|spineshatter"] = { 14, 4, 40, 256 },
			["Tamár|spineshatter"] = { 14, 4, 43, 254 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 360 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 311 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 302 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 171 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 237 },
			["Forksache|spineshatter"] = { 6, 5, 22, 261 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 465 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 236 },
			["Nennx|spineshatter"] = { 6, 5, 20, 260 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 253 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 372 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 464 },
			["Öt|spineshatter"] = { 5, 5, -22, 468 },
			["Quernx|spineshatter"] = { 6, 4, -16, 245 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 244 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 472 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 326 },
			["Qusy|spineshatter"] = { 4, 4, -33, 165 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 322 },
			["Flindy|spineshatter"] = { 1, 5, -85, 165 },
			["Malté|spineshatter"] = { 4, 1, -5, 345 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 480 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 229 },
			["Neepz|spineshatter"] = { 4, 0, 18, 627 },
			["Primár|spineshatter"] = { 3, 1, 10, 229 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 627 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 396 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 396 },
			["Syztem|spineshatter"] = { 3, 0, 12, 446 },
			["Instantv|spineshatter"] = { 1, 0, 6, 244 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 165 },
		},
	},
}

