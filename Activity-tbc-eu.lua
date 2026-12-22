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
	built = 1797901166,
	builtText = "2026-12-21 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Monstr|thunderstrike"] = { 11, 2, 43, 111 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 177 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 177 },
			["Flindy|spineshatter"] = { 1, 5, -85, 105 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 169 },
			["Primár|spineshatter"] = { 3, 1, 10, 169 },
			["Qusy|spineshatter"] = { 1, 1, -12, 105 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 287 },
			["Ellilol|thunderstrike"] = { 10, 14, -48, 182 },
			["Skullords|spineshatter"] = { 13, 10, 69, 230 },
			["Shadøwsfall|thunderstrike"] = { 10, 12, -17, 186 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 357 },
			["Koeter|spineshatter"] = { 14, 4, 40, 197 },
			["Tamár|spineshatter"] = { 14, 4, 43, 194 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 251 },
			["Mblol|spineshatter"] = { 9, 5, 9, 285 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 242 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 111 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 177 },
			["Forksache|spineshatter"] = { 6, 5, 22, 201 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 177 },
			["Nennx|spineshatter"] = { 6, 5, 20, 201 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 194 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 312 },
			["Quernx|spineshatter"] = { 6, 4, -16, 185 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 184 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 266 },
			["Qusy|spineshatter"] = { 4, 4, -33, 105 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 262 },
			["Thadoraa|spineshatter"] = { 5, 3, 16, 301 },
			["Flindy|spineshatter"] = { 1, 5, -85, 105 },
			["Malté|spineshatter"] = { 4, 1, -5, 285 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 169 },
			["Primár|spineshatter"] = { 3, 1, 10, 169 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 336 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 336 },
			["Instantv|spineshatter"] = { 1, 0, 6, 185 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 287 },
			["Skullords|spineshatter"] = { 15, 12, 78, 230 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 182 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 186 },
			["Mblol|spineshatter"] = { 11, 10, -32, 285 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 357 },
			["Koeter|spineshatter"] = { 14, 4, 40, 197 },
			["Tamár|spineshatter"] = { 14, 4, 43, 194 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 301 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 251 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 242 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 111 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 177 },
			["Forksache|spineshatter"] = { 6, 5, 22, 201 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 405 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 177 },
			["Nennx|spineshatter"] = { 6, 5, 20, 201 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 194 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 312 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 404 },
			["Öt|spineshatter"] = { 5, 5, -22, 408 },
			["Quernx|spineshatter"] = { 6, 4, -16, 185 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 184 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 412 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 266 },
			["Qusy|spineshatter"] = { 4, 4, -33, 105 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 262 },
			["Flindy|spineshatter"] = { 1, 5, -85, 105 },
			["Malté|spineshatter"] = { 4, 1, -5, 285 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 421 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 169 },
			["Neepz|spineshatter"] = { 4, 0, 18, 567 },
			["Primár|spineshatter"] = { 3, 1, 10, 169 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 567 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 336 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 336 },
			["Syztem|spineshatter"] = { 3, 0, 12, 386 },
			["Instantv|spineshatter"] = { 1, 0, 6, 185 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 287 },
			["Skullords|spineshatter"] = { 15, 12, 78, 230 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 182 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 186 },
			["Mblol|spineshatter"] = { 11, 10, -32, 285 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 357 },
			["Koeter|spineshatter"] = { 14, 4, 40, 197 },
			["Tamár|spineshatter"] = { 14, 4, 43, 194 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 301 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 251 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 242 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 111 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 177 },
			["Forksache|spineshatter"] = { 6, 5, 22, 201 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 405 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 177 },
			["Nennx|spineshatter"] = { 6, 5, 20, 201 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 194 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 312 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 404 },
			["Öt|spineshatter"] = { 5, 5, -22, 408 },
			["Quernx|spineshatter"] = { 6, 4, -16, 185 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 184 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 412 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 266 },
			["Qusy|spineshatter"] = { 4, 4, -33, 105 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 262 },
			["Flindy|spineshatter"] = { 1, 5, -85, 105 },
			["Malté|spineshatter"] = { 4, 1, -5, 285 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 421 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 169 },
			["Neepz|spineshatter"] = { 4, 0, 18, 567 },
			["Primár|spineshatter"] = { 3, 1, 10, 169 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 567 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 336 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 336 },
			["Syztem|spineshatter"] = { 3, 0, 12, 386 },
			["Instantv|spineshatter"] = { 1, 0, 6, 185 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
}

