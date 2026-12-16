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
	built = 1797422360,
	builtText = "2026-12-16 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 122 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 122 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 17, 7, -8, 122 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 585 },
			["Clivv|spineshatter"] = { 4, 3, 34, 704 },
			["Daisyqt|spineshatter"] = { 4, 3, 34, 702 },
			["Sprö|spineshatter"] = { 4, 2, 7, 700 },
			["ßéstcømp|spineshatter"] = { 4, 2, 1, 700 },
			["Izabelyrg|spineshatter"] = { 3, 2, -3, 714 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 684 },
			["Lôlgroundit|spineshatter"] = { 1, 0, 7, 650 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 704 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 702 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 748 },
			["Vemma|spineshatter"] = { 19, 22, -32, 744 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 714 },
			["Brubru|spineshatter"] = { 17, 7, -8, 122 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 734 },
			["Quernx|spineshatter"] = { 12, 9, -20, 861 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 860 },
			["Sprö|spineshatter"] = { 14, 6, 101, 700 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 700 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 947 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 945 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 842 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 996 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 765 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 830 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 881 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 882 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 765 },
			["Forksache|spineshatter"] = { 7, 6, 11, 832 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 917 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 650 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 988 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 919 },
			["Nennx|spineshatter"] = { 7, 6, 5, 832 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 877 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 987 },
			["Firles|spineshatter"] = { 6, 6, -40, 1029 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1021 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 765 },
			["Skullords|spineshatter"] = { 10, 2, 10, 1125 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 945 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 861 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 942 },
			["Delivers|spineshatter"] = { 8, 3, 29, 945 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1084 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 765 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 765 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 917 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 765 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 585 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 901 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 902 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 899 },
			["Doko|spineshatter"] = { 5, 4, 6, 1030 },
			["Walida|spineshatter"] = { 5, 4, 6, 980 },
			["Luxani|spineshatter"] = { 6, 2, 43, 945 },
			["Weavex|spineshatter"] = { 6, 2, 47, 945 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 765 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 765 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 945 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1001 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 902 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 684 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 853 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1125 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1235 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 771 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 772 },
			["Brubru|spineshatter"] = { 3, 0, 12, 945 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 945 },
			["Palabola|spineshatter"] = { 3, 0, 12, 945 },
			["Vemma|spineshatter"] = { 1, 2, -26, 945 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 945 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 945 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 945 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 764 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 765 },
			["Palabola|spineshatter"] = { 25, 1, 83, 765 },
			["Glk|spineshatter"] = { 9, 1, 27, 990 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 765 },
			["Vemma|spineshatter"] = { 1, 1, -17, 765 },
		},
	},
}

