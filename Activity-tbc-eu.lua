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
	built = 1797425960,
	builtText = "2026-12-16 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 182 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 17, 7, -8, 182 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 645 },
			["Lôlgroundit|spineshatter"] = { 1, 0, 7, 710 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 764 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 762 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 808 },
			["Vemma|spineshatter"] = { 19, 22, -32, 804 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 774 },
			["Brubru|spineshatter"] = { 17, 7, -8, 182 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 794 },
			["Quernx|spineshatter"] = { 12, 9, -20, 921 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 920 },
			["Sprö|spineshatter"] = { 14, 6, 101, 760 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 760 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1007 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1005 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 902 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 1056 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 825 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 890 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 941 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 942 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 825 },
			["Forksache|spineshatter"] = { 7, 6, 11, 892 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 977 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 710 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1048 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 979 },
			["Nennx|spineshatter"] = { 7, 6, 5, 892 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 937 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1047 },
			["Firles|spineshatter"] = { 6, 6, -40, 1089 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1081 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 825 },
			["Skullords|spineshatter"] = { 10, 2, 10, 1185 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1005 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 921 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1002 },
			["Delivers|spineshatter"] = { 8, 3, 29, 1005 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1144 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 825 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 825 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 977 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 825 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 645 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 961 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 962 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 959 },
			["Doko|spineshatter"] = { 5, 4, 6, 1090 },
			["Walida|spineshatter"] = { 5, 4, 6, 1040 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1005 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1005 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 825 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 825 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1005 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1061 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 962 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 744 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 913 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1185 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1295 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 831 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 832 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1005 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1005 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1005 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1005 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1005 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1005 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1005 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 824 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 825 },
			["Palabola|spineshatter"] = { 25, 1, 83, 825 },
			["Glk|spineshatter"] = { 9, 1, 27, 1050 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 825 },
			["Vemma|spineshatter"] = { 1, 1, -17, 825 },
		},
	},
}

