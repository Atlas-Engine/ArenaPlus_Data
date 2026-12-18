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
	built = 1797569964,
	builtText = "2026-12-17 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 19, 16, 47, 315 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 254 },
			["Zanven|spineshatter"] = { 16, 11, 38, 254 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 356 },
			["Palabola|spineshatter"] = { 20, 6, 183, 345 },
			["Clivv|spineshatter"] = { 11, 13, -19, 320 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 345 },
			["Mblol|spineshatter"] = { 3, 11, -94, 279 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 225 },
			["Riotx|spineshatter"] = { 5, 3, -8, 268 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 264 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 211 },
			["Oldp|spineshatter"] = { 2, 2, -1, 345 },
			["Instantv|spineshatter"] = { 2, 0, 6, 345 },
			["Sonickan|thunderstrike"] = { 0, 1, -9, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 320 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 315 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 254 },
			["Palabola|spineshatter"] = { 20, 7, 177, 345 },
			["Zanven|spineshatter"] = { 16, 11, 38, 254 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 356 },
			["Mblol|spineshatter"] = { 12, 12, -23, 279 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 407 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 407 },
			["Carrado|spineshatter"] = { 10, 10, -64, 456 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 454 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 686 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 345 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 410 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 409 },
			["Skullords|spineshatter"] = { 7, 6, -63, 705 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 416 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 418 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 565 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 418 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 365 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 402 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 486 },
			["Swob|spineshatter"] = { 3, 6, -31, 365 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 225 },
			["Riotx|spineshatter"] = { 5, 3, -8, 268 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 264 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 211 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 479 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 613 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 525 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 525 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 444 },
			["Oldp|spineshatter"] = { 2, 2, -1, 345 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 345 },
			["Instantv|spineshatter"] = { 2, 0, 6, 345 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 690 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 320 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 315 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 254 },
			["Palabola|spineshatter"] = { 20, 7, 177, 345 },
			["Zanven|spineshatter"] = { 16, 11, 38, 254 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 356 },
			["Mblol|spineshatter"] = { 12, 12, -23, 279 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 407 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 407 },
			["Carrado|spineshatter"] = { 10, 10, -64, 456 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 454 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 686 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 345 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 410 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 409 },
			["Skullords|spineshatter"] = { 7, 6, -63, 705 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 365 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 416 },
			["Swob|spineshatter"] = { 5, 6, -19, 365 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 418 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 565 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 418 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 402 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 486 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 225 },
			["Riotx|spineshatter"] = { 5, 3, -8, 268 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 264 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 211 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 479 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 613 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 525 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 525 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 444 },
			["Oldp|spineshatter"] = { 2, 2, -1, 345 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 345 },
			["Instantv|spineshatter"] = { 2, 0, 6, 345 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 885 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 690 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 960 },
			["Quzy|spineshatter"] = { 1, 0, 5, 952 },
			["Shifting|spineshatter"] = { 0, 1, -4, 885 },
		},
	},
}

