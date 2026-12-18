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
	built = 1797591560,
	builtText = "2026-12-18 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 19, 16, 47, 675 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 614 },
			["Zanven|spineshatter"] = { 16, 11, 38, 614 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 716 },
			["Palabola|spineshatter"] = { 20, 6, 183, 705 },
			["Clivv|spineshatter"] = { 11, 13, -19, 679 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 705 },
			["Mblol|spineshatter"] = { 3, 11, -94, 639 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 585 },
			["Riotx|spineshatter"] = { 5, 3, -8, 628 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 624 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 571 },
			["Oldp|spineshatter"] = { 2, 2, -1, 705 },
			["Instantv|spineshatter"] = { 2, 0, 6, 705 },
			["Sonickan|thunderstrike"] = { 0, 1, -9, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 679 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 675 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 614 },
			["Palabola|spineshatter"] = { 20, 7, 177, 705 },
			["Zanven|spineshatter"] = { 16, 11, 38, 614 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 716 },
			["Mblol|spineshatter"] = { 12, 12, -23, 639 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 767 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 767 },
			["Carrado|spineshatter"] = { 10, 10, -64, 816 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 814 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 1046 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 705 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 770 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 769 },
			["Skullords|spineshatter"] = { 7, 6, -63, 1065 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 725 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 776 },
			["Swob|spineshatter"] = { 5, 6, -19, 725 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 778 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 924 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 778 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 762 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 846 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 585 },
			["Riotx|spineshatter"] = { 5, 3, -8, 628 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 624 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 571 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 839 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 973 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 885 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 885 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 804 },
			["Oldp|spineshatter"] = { 2, 2, -1, 705 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 705 },
			["Instantv|spineshatter"] = { 2, 0, 6, 705 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1245 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 1050 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1320 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1312 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1245 },
		},
	},
}

