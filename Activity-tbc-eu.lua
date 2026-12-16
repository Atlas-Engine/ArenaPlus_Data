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
	built = 1797415157,
	builtText = "2026-12-16 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 20, 15, 584 },
			["Daisyqt|spineshatter"] = { 19, 20, 15, 582 },
			["Träkniv|spineshatter"] = { 17, 17, -1, 628 },
			["Vemma|spineshatter"] = { 17, 17, 4, 624 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 614 },
			["Sprö|spineshatter"] = { 14, 6, 101, 580 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 580 },
			["Izabelyrg|spineshatter"] = { 11, 6, 24, 594 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 710 },
			["Brubru|spineshatter"] = { 11, 3, 18, 377 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 645 },
			["Forksache|spineshatter"] = { 7, 6, 11, 712 },
			["Nennx|spineshatter"] = { 7, 6, 5, 712 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 645 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 645 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 645 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 465 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 645 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 645 },
			["Kugellblitz|spineshatter"] = { 1, 3, -48, 645 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 564 },
			["Lôlgroundit|spineshatter"] = { 1, 0, 7, 530 },
			["Nutcracky|spineshatter"] = { 0, 1, -15, 645 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 651 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 652 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 644 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 645 },
			["Palabola|spineshatter"] = { 25, 1, 83, 645 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 645 },
			["Vemma|spineshatter"] = { 1, 0, 0, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 584 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 582 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 628 },
			["Vemma|spineshatter"] = { 19, 22, -32, 624 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 594 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 614 },
			["Quernx|spineshatter"] = { 12, 9, -20, 741 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 740 },
			["Sprö|spineshatter"] = { 14, 6, 101, 580 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 580 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 827 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 825 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 722 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 876 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 645 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 710 },
			["Brubru|spineshatter"] = { 11, 3, 18, 377 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 761 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 762 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 645 },
			["Forksache|spineshatter"] = { 7, 6, 11, 712 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 797 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 530 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 868 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 799 },
			["Nennx|spineshatter"] = { 7, 6, 5, 712 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 757 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 867 },
			["Firles|spineshatter"] = { 6, 6, -40, 909 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 901 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 645 },
			["Skullords|spineshatter"] = { 10, 2, 10, 1005 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 825 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 741 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 822 },
			["Delivers|spineshatter"] = { 8, 3, 29, 825 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 964 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 645 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 645 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 797 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 645 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 465 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 781 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 782 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 779 },
			["Doko|spineshatter"] = { 5, 4, 6, 910 },
			["Walida|spineshatter"] = { 5, 4, 6, 860 },
			["Luxani|spineshatter"] = { 6, 2, 43, 825 },
			["Weavex|spineshatter"] = { 6, 2, 47, 825 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 645 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 645 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 825 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 881 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 782 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 564 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 733 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1005 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1115 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 651 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 652 },
			["Brubru|spineshatter"] = { 3, 0, 12, 825 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 825 },
			["Palabola|spineshatter"] = { 3, 0, 12, 825 },
			["Vemma|spineshatter"] = { 1, 2, -26, 825 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 825 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 825 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 825 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 644 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 645 },
			["Palabola|spineshatter"] = { 25, 1, 83, 645 },
			["Glk|spineshatter"] = { 9, 1, 27, 870 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 645 },
			["Vemma|spineshatter"] = { 1, 1, -17, 645 },
		},
	},
}

