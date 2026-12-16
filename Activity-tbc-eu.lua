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
	built = 1797429561,
	builtText = "2026-12-16 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 242 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 4, -20, 242 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 824 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 822 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 868 },
			["Vemma|spineshatter"] = { 19, 22, -32, 864 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 834 },
			["Brubru|spineshatter"] = { 17, 7, -8, 242 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 854 },
			["Quernx|spineshatter"] = { 12, 9, -20, 981 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 980 },
			["Sprö|spineshatter"] = { 14, 6, 101, 820 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 820 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1067 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1065 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 962 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 1116 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 885 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 950 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1001 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1002 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 885 },
			["Forksache|spineshatter"] = { 7, 6, 11, 952 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 1037 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 770 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1108 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 1039 },
			["Nennx|spineshatter"] = { 7, 6, 5, 952 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 997 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1108 },
			["Firles|spineshatter"] = { 6, 6, -40, 1149 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1141 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 885 },
			["Skullords|spineshatter"] = { 10, 2, 10, 1245 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1065 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 981 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1062 },
			["Delivers|spineshatter"] = { 8, 3, 29, 1065 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1204 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 885 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 885 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1037 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 885 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 705 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1021 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1022 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1019 },
			["Doko|spineshatter"] = { 5, 4, 6, 1150 },
			["Walida|spineshatter"] = { 5, 4, 6, 1100 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1065 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1065 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 885 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 885 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1065 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1121 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1022 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 804 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 973 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1245 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1355 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 891 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 892 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1065 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1065 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1065 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1065 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1065 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1065 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1065 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 884 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 885 },
			["Palabola|spineshatter"] = { 25, 1, 83, 885 },
			["Glk|spineshatter"] = { 9, 1, 27, 1110 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 885 },
			["Vemma|spineshatter"] = { 1, 1, -17, 885 },
		},
	},
}

