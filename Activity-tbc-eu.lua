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
	built = 1797411559,
	builtText = "2026-12-16 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 1, 0, 1, 317 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 20, 15, 524 },
			["Daisyqt|spineshatter"] = { 19, 20, 15, 522 },
			["Träkniv|spineshatter"] = { 17, 17, -1, 568 },
			["Vemma|spineshatter"] = { 17, 17, 4, 564 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 554 },
			["Izabelyrg|spineshatter"] = { 15, 8, 53, 534 },
			["Sprö|spineshatter"] = { 14, 6, 101, 520 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 520 },
			["Quernx|spineshatter"] = { 7, 9, -52, 681 },
			["Stupidänimal|spineshatter"] = { 7, 9, -45, 680 },
			["Sonickan|thunderstrike"] = { 9, 6, 6, 662 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 650 },
			["Brubru|spineshatter"] = { 11, 3, 18, 317 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 585 },
			["Forksache|spineshatter"] = { 7, 6, 11, 652 },
			["Nennx|spineshatter"] = { 7, 6, 5, 652 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 681 },
			["Egirlshealer|spineshatter"] = { 6, 5, 24, 701 },
			["Gangstuh|spineshatter"] = { 6, 5, 24, 702 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 585 },
			["Nosoxx|thunderstrike"] = { 6, 5, -8, 697 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 585 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 585 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 405 },
			["Vetó|thunderstrike"] = { 2, 6, -31, 719 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 585 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 585 },
			["Kugellblitz|spineshatter"] = { 1, 3, -48, 585 },
			["Nutcracky|spineshatter"] = { 1, 3, -39, 585 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 504 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 673 },
			["Lôlgroundit|spineshatter"] = { 1, 0, 7, 470 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 591 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 592 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 584 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 585 },
			["Palabola|spineshatter"] = { 25, 1, 83, 585 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 585 },
			["Vemma|spineshatter"] = { 1, 0, 0, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 524 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 522 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 568 },
			["Vemma|spineshatter"] = { 19, 22, -32, 564 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 534 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 554 },
			["Quernx|spineshatter"] = { 12, 9, -20, 681 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 680 },
			["Sprö|spineshatter"] = { 14, 6, 101, 520 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 520 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 767 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 765 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 662 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 816 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 585 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 650 },
			["Brubru|spineshatter"] = { 11, 3, 18, 317 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 701 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 702 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 585 },
			["Forksache|spineshatter"] = { 7, 6, 11, 652 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 737 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 470 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 808 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 739 },
			["Nennx|spineshatter"] = { 7, 6, 5, 652 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 697 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 807 },
			["Firles|spineshatter"] = { 6, 6, -40, 849 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 841 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 585 },
			["Skullords|spineshatter"] = { 10, 2, 10, 945 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 765 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 681 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 762 },
			["Delivers|spineshatter"] = { 8, 3, 29, 765 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 904 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 585 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 585 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 737 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 585 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 405 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 721 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 722 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 719 },
			["Doko|spineshatter"] = { 5, 4, 6, 850 },
			["Walida|spineshatter"] = { 5, 4, 6, 800 },
			["Luxani|spineshatter"] = { 6, 2, 43, 765 },
			["Weavex|spineshatter"] = { 6, 2, 47, 765 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 585 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 585 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 765 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 821 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 722 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 504 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 673 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 945 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1055 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 591 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 592 },
			["Brubru|spineshatter"] = { 3, 0, 12, 765 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 765 },
			["Palabola|spineshatter"] = { 3, 0, 12, 765 },
			["Vemma|spineshatter"] = { 1, 2, -26, 765 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 765 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 765 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 765 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 584 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 585 },
			["Palabola|spineshatter"] = { 25, 1, 83, 585 },
			["Glk|spineshatter"] = { 9, 1, 27, 810 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 585 },
			["Vemma|spineshatter"] = { 1, 1, -17, 585 },
		},
	},
}

