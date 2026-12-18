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
	built = 1797573563,
	builtText = "2026-12-18 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 6, 8, 314 },
			["Zanven|spineshatter"] = { 8, 6, 8, 314 },
			["Mblol|spineshatter"] = { 2, 8, -60, 339 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 285 },
			["Riotx|spineshatter"] = { 5, 3, -8, 328 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 324 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 271 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 380 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 375 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 314 },
			["Palabola|spineshatter"] = { 20, 7, 177, 405 },
			["Zanven|spineshatter"] = { 16, 11, 38, 314 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 416 },
			["Mblol|spineshatter"] = { 12, 12, -23, 339 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 467 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 467 },
			["Carrado|spineshatter"] = { 10, 10, -64, 516 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 514 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 405 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 470 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 469 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 476 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 478 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 625 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 478 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 425 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 462 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 546 },
			["Swob|spineshatter"] = { 3, 6, -31, 425 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 285 },
			["Riotx|spineshatter"] = { 5, 3, -8, 328 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 324 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 271 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 539 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 673 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 585 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 585 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 504 },
			["Oldp|spineshatter"] = { 2, 2, -1, 405 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 405 },
			["Instantv|spineshatter"] = { 2, 0, 6, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 380 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 375 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 314 },
			["Palabola|spineshatter"] = { 20, 7, 177, 405 },
			["Zanven|spineshatter"] = { 16, 11, 38, 314 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 416 },
			["Mblol|spineshatter"] = { 12, 12, -23, 339 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 467 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 467 },
			["Carrado|spineshatter"] = { 10, 10, -64, 516 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 514 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 746 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 405 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 470 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 469 },
			["Skullords|spineshatter"] = { 7, 6, -63, 765 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 425 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 476 },
			["Swob|spineshatter"] = { 5, 6, -19, 425 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 478 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 625 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 478 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 462 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 546 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 285 },
			["Riotx|spineshatter"] = { 5, 3, -8, 328 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 324 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 271 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 539 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 673 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 585 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 585 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 504 },
			["Oldp|spineshatter"] = { 2, 2, -1, 405 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 405 },
			["Instantv|spineshatter"] = { 2, 0, 6, 405 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 945 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 750 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1020 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1012 },
			["Shifting|spineshatter"] = { 0, 1, -4, 945 },
		},
	},
}

