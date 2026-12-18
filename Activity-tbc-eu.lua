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
	built = 1797584362,
	builtText = "2026-12-18 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 559 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 555 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 494 },
			["Zanven|spineshatter"] = { 16, 11, 38, 494 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 596 },
			["Palabola|spineshatter"] = { 20, 6, 183, 585 },
			["Orcabrina|spineshatter"] = { 7, 13, -103, 647 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 647 },
			["Carrado|spineshatter"] = { 8, 9, -56, 696 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 585 },
			["Xexxi|spineshatter"] = { 8, 9, 21, 694 },
			["Mblol|spineshatter"] = { 3, 11, -94, 519 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 650 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 649 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 656 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 658 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 658 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 605 },
			["Swob|spineshatter"] = { 3, 6, -31, 605 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 465 },
			["Riotx|spineshatter"] = { 5, 3, -8, 508 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 504 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 642 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 451 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 684 },
			["Oldp|spineshatter"] = { 2, 2, -1, 585 },
			["Instantv|spineshatter"] = { 2, 0, 6, 585 },
			["Zizzap|spineshatter"] = { 2, 0, 23, 719 },
			["Sonickan|thunderstrike"] = { 0, 1, -9, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 559 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 555 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 494 },
			["Palabola|spineshatter"] = { 20, 7, 177, 585 },
			["Zanven|spineshatter"] = { 16, 11, 38, 494 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 596 },
			["Mblol|spineshatter"] = { 12, 12, -23, 519 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 647 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 647 },
			["Carrado|spineshatter"] = { 10, 10, -64, 696 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 694 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 926 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 585 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 650 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 649 },
			["Skullords|spineshatter"] = { 7, 6, -63, 945 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 605 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 656 },
			["Swob|spineshatter"] = { 5, 6, -19, 605 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 658 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 804 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 658 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 642 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 726 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 465 },
			["Riotx|spineshatter"] = { 5, 3, -8, 508 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 504 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 451 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 719 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 853 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 765 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 765 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 684 },
			["Oldp|spineshatter"] = { 2, 2, -1, 585 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 585 },
			["Instantv|spineshatter"] = { 2, 0, 6, 585 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1125 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 930 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1200 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1192 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1125 },
		},
	},
}

