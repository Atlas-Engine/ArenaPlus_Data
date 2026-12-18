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
	built = 1797580758,
	builtText = "2026-12-18 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 499 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 495 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 434 },
			["Palabola|spineshatter"] = { 20, 7, 177, 525 },
			["Zanven|spineshatter"] = { 16, 11, 38, 434 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 536 },
			["Mblol|spineshatter"] = { 12, 12, -23, 459 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 587 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 587 },
			["Carrado|spineshatter"] = { 10, 10, -64, 636 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 634 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 525 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 590 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 589 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 596 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 598 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 598 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 545 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 582 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 666 },
			["Swob|spineshatter"] = { 3, 6, -31, 545 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 405 },
			["Riotx|spineshatter"] = { 5, 3, -8, 448 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 444 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 391 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 659 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 705 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 705 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 624 },
			["Oldp|spineshatter"] = { 2, 2, -1, 525 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 525 },
			["Instantv|spineshatter"] = { 2, 0, 6, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 499 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 495 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 434 },
			["Palabola|spineshatter"] = { 20, 7, 177, 525 },
			["Zanven|spineshatter"] = { 16, 11, 38, 434 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 536 },
			["Mblol|spineshatter"] = { 12, 12, -23, 459 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 587 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 587 },
			["Carrado|spineshatter"] = { 10, 10, -64, 636 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 634 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 866 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 525 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 590 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 589 },
			["Skullords|spineshatter"] = { 7, 6, -63, 885 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 545 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 596 },
			["Swob|spineshatter"] = { 5, 6, -19, 545 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 598 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 744 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 598 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 582 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 666 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 405 },
			["Riotx|spineshatter"] = { 5, 3, -8, 448 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 444 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 391 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 659 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 793 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 705 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 705 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 624 },
			["Oldp|spineshatter"] = { 2, 2, -1, 525 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 525 },
			["Instantv|spineshatter"] = { 2, 0, 6, 525 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1065 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 870 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1140 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1132 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1065 },
		},
	},
}

