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
	built = 1797548363,
	builtText = "2026-12-17 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 13, -103, 47 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 47 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 50 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 49 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 56 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 58 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 58 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 5 },
			["Swob|spineshatter"] = { 3, 6, -31, 5 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 14, -114, 47 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 47 },
			["Carrado|spineshatter"] = { 10, 10, -64, 96 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 94 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 50 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 49 },
			["Clivv|spineshatter"] = { 8, 3, 66, 110 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 56 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 58 },
			["Mblol|spineshatter"] = { 9, 1, 71, 165 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 58 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 5 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 42 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 126 },
			["Swob|spineshatter"] = { 3, 6, -31, 5 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 119 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 165 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 165 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 84 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 165 },
			["Palabola|spineshatter"] = { 0, 1, -6, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 14, -114, 47 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 47 },
			["Carrado|spineshatter"] = { 10, 10, -64, 96 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 94 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 326 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 50 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 49 },
			["Skullords|spineshatter"] = { 7, 6, -63, 345 },
			["Clivv|spineshatter"] = { 8, 3, 66, 110 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 56 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 58 },
			["Mblol|spineshatter"] = { 9, 1, 71, 165 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 205 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 58 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 5 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 42 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 126 },
			["Swob|spineshatter"] = { 3, 6, -31, 5 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 119 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 253 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 165 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 165 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 84 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 165 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 330 },
			["Palabola|spineshatter"] = { 0, 1, -6, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 14, -114, 47 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 47 },
			["Carrado|spineshatter"] = { 10, 10, -64, 96 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 94 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 326 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 50 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 49 },
			["Skullords|spineshatter"] = { 7, 6, -63, 345 },
			["Clivv|spineshatter"] = { 8, 3, 66, 110 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 5 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 56 },
			["Swob|spineshatter"] = { 5, 6, -19, 5 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 58 },
			["Mblol|spineshatter"] = { 9, 1, 71, 165 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 205 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 58 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 42 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 126 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 119 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 253 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 165 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 165 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 84 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 165 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 525 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 330 },
			["Palabola|spineshatter"] = { 0, 1, -6, 165 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 600 },
			["Quzy|spineshatter"] = { 1, 0, 5, 592 },
			["Shifting|spineshatter"] = { 0, 1, -4, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 18, 12, 93, 110 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 47 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 47 },
			["Carrado|spineshatter"] = { 10, 10, -64, 96 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 94 },
			["Brubru|spineshatter"] = { 9, 10, 15, 1437 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 1394 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 326 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 1425 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 50 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 49 },
			["Skullords|spineshatter"] = { 7, 6, -63, 345 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 5 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 56 },
			["Swob|spineshatter"] = { 5, 6, -19, 5 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 58 },
			["Casperle|spineshatter"] = { 8, 2, 39, 1356 },
			["Koeter|spineshatter"] = { 8, 2, 21, 1370 },
			["Mblol|spineshatter"] = { 9, 1, 71, 165 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 205 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 58 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 42 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 126 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 119 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 1385 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 1385 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 253 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 165 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 165 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 84 },
			["Sonickan|thunderstrike"] = { 0, 2, -16, 165 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 525 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 1368 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 1245 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 330 },
			["Palabola|spineshatter"] = { 0, 1, -6, 165 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 600 },
			["Quzy|spineshatter"] = { 1, 0, 5, 592 },
			["Shifting|spineshatter"] = { 0, 1, -4, 525 },
		},
	},
}

