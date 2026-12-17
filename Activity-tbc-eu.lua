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
	built = 1797544763,
	builtText = "2026-12-17 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrado|spineshatter"] = { 8, 9, -56, 36 },
			["Xexxi|spineshatter"] = { 8, 9, 21, 34 },
			["Clivv|spineshatter"] = { 8, 3, 66, 50 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 24 },
			["Zizzap|spineshatter"] = { 2, 0, 23, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrado|spineshatter"] = { 10, 10, -64, 36 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 34 },
			["Clivv|spineshatter"] = { 8, 3, 66, 50 },
			["Mblol|spineshatter"] = { 9, 1, 71, 105 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 145 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 66 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 59 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 105 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 105 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 24 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 105 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 105 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 105 },
			["Palabola|spineshatter"] = { 0, 1, -6, 105 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrado|spineshatter"] = { 10, 10, -64, 36 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 34 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 266 },
			["Skullords|spineshatter"] = { 7, 6, -63, 285 },
			["Clivv|spineshatter"] = { 8, 3, 66, 50 },
			["Mblol|spineshatter"] = { 9, 1, 71, 105 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 145 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 66 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 59 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 193 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 105 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 105 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 24 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 105 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 105 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 270 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 105 },
			["Palabola|spineshatter"] = { 0, 1, -6, 105 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrado|spineshatter"] = { 10, 10, -64, 36 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 34 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 266 },
			["Skullords|spineshatter"] = { 7, 6, -63, 285 },
			["Clivv|spineshatter"] = { 8, 3, 66, 50 },
			["Mblol|spineshatter"] = { 9, 1, 71, 105 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 145 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 66 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 59 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 193 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 105 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 105 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 24 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 387 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 105 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 105 },
			["Swob|spineshatter"] = { 2, 0, 12, 387 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 465 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 270 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 105 },
			["Palabola|spineshatter"] = { 0, 1, -6, 105 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 540 },
			["Quzy|spineshatter"] = { 1, 0, 5, 532 },
			["Shifting|spineshatter"] = { 0, 1, -4, 465 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 18, 12, 93, 50 },
			["Carrado|spineshatter"] = { 10, 10, -64, 36 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 34 },
			["Brubru|spineshatter"] = { 9, 10, 15, 1377 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 1334 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 266 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 1365 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 1383 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 1383 },
			["Skullords|spineshatter"] = { 7, 6, -63, 285 },
			["Casperle|spineshatter"] = { 8, 2, 39, 1296 },
			["Koeter|spineshatter"] = { 8, 2, 21, 1310 },
			["Mblol|spineshatter"] = { 9, 1, 71, 105 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 145 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 1398 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 66 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 59 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 1325 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 1325 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 193 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 105 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 105 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 24 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 387 },
			["Kiirbylølz|thunderstrike"] = { 2, 0, 33, 105 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 105 },
			["Swob|spineshatter"] = { 2, 0, 12, 387 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 465 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 1308 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 1185 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 270 },
			["Orcabrina|spineshatter"] = { 0, 1, -11, 105 },
			["Palabola|spineshatter"] = { 0, 1, -6, 105 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 540 },
			["Quzy|spineshatter"] = { 1, 0, 5, 532 },
			["Shifting|spineshatter"] = { 0, 1, -4, 465 },
			["Sustanøn|spineshatter"] = { 0, 1, -11, 105 },
		},
	},
}

