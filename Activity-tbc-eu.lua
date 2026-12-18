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
	built = 1797577162,
	builtText = "2026-12-18 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 345 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 331 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 439 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 435 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 374 },
			["Palabola|spineshatter"] = { 20, 7, 177, 465 },
			["Zanven|spineshatter"] = { 16, 11, 38, 374 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 476 },
			["Mblol|spineshatter"] = { 12, 12, -23, 399 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 527 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 527 },
			["Carrado|spineshatter"] = { 10, 10, -64, 576 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 574 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 465 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 530 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 529 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 536 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 538 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 684 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 538 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 485 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 522 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 606 },
			["Swob|spineshatter"] = { 3, 6, -31, 485 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 345 },
			["Riotx|spineshatter"] = { 5, 3, -8, 388 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 384 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 331 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 599 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 645 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 645 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 564 },
			["Oldp|spineshatter"] = { 2, 2, -1, 465 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 465 },
			["Instantv|spineshatter"] = { 2, 0, 6, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 439 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 435 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 374 },
			["Palabola|spineshatter"] = { 20, 7, 177, 465 },
			["Zanven|spineshatter"] = { 16, 11, 38, 374 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 476 },
			["Mblol|spineshatter"] = { 12, 12, -23, 399 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 527 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 527 },
			["Carrado|spineshatter"] = { 10, 10, -64, 576 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 574 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 806 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 465 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 530 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 529 },
			["Skullords|spineshatter"] = { 7, 6, -63, 825 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 485 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 536 },
			["Swob|spineshatter"] = { 5, 6, -19, 485 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 538 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 684 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 538 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 522 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 606 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 345 },
			["Riotx|spineshatter"] = { 5, 3, -8, 388 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 384 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 331 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 599 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 733 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 645 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 645 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 564 },
			["Oldp|spineshatter"] = { 2, 2, -1, 465 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 465 },
			["Instantv|spineshatter"] = { 2, 0, 6, 465 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1005 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 810 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1080 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1072 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1005 },
		},
	},
}

