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
	built = 1798030763,
	builtText = "2026-12-23 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 11, -32, 700 },
			["Daisyqt|spineshatter"] = { 8, 11, -32, 701 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 704 },
			["Mblol|spineshatter"] = { 14, 5, 69, 699 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 1, 1, -14, 692 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 25, 1, 699 },
			["Clivv|spineshatter"] = { 19, 28, -75, 700 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 701 },
			["Kugellblitz|spineshatter"] = { 16, 22, -110, 876 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 951 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 985 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 987 },
			["Psychapeute|spineshatter"] = { 20, 11, -39, 877 },
			["Zeby|spineshatter"] = { 16, 13, -206, 895 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1005 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 883 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 927 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1031 },
			["Quzy|spineshatter"] = { 11, 14, -177, 963 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1031 },
			["Brubru|spineshatter"] = { 15, 9, 132, 846 },
			["Qusy|spineshatter"] = { 11, 13, -142, 884 },
			["Firles|spineshatter"] = { 13, 10, -18, 774 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 1080 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 775 },
			["Queterror|spineshatter"] = { 10, 13, 83, 825 },
			["Nimmsi|thunderstrike"] = { 14, 8, 85, 1122 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 919 },
			["Phukkhislife|thunderstrike"] = { 14, 8, 97, 1122 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 887 },
			["Syztem|spineshatter"] = { 8, 12, -71, 950 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 1021 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 704 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1054 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 1045 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 1081 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 1103 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 859 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1028 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 858 },
			["Nutcracky|spineshatter"] = { 7, 9, 8, 990 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 859 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 978 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 974 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 795 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 796 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1119 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 1282 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1043 },
			["Doko|spineshatter"] = { 4, 7, -60, 1061 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1062 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1158 },
			["Thanora|spineshatter"] = { 7, 4, -8, 1282 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 825 },
			["Walida|spineshatter"] = { 4, 7, -60, 1059 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 825 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 825 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 938 },
			["Lotorx|spineshatter"] = { 8, 2, 26, 1108 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1133 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1005 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 775 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 825 },
			["Weavex|spineshatter"] = { 3, 7, -23, 1005 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 958 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 873 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 997 },
			["Elumge|spineshatter"] = { 3, 5, -52, 781 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 997 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1005 },
			["Intent|spineshatter"] = { 3, 5, -41, 781 },
			["Isityou|spineshatter"] = { 3, 5, -7, 990 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1152 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1077 },
			["Forksache|spineshatter"] = { 6, 1, 66, 931 },
			["Nennx|spineshatter"] = { 6, 1, 65, 931 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 996 },
			["Zanven|spineshatter"] = { 3, 3, 15, 966 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1061 },
			["Empted|thunderstrike"] = { 0, 5, -36, 1334 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1005 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 1341 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1005 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1053 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 1256 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1157 },
			["Anla|spineshatter"] = { 4, 0, 34, 1005 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1005 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 1337 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 1256 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1139 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1005 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1185 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 1329 },
			["Sprö|spineshatter"] = { 3, 0, 37, 825 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 825 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 825 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 825 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 987 },
			["Vemma|spineshatter"] = { 1, 0, 6, 951 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 847 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 846 },
			["Glk|spineshatter"] = { 10, 0, 57, 1005 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 842 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 823 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1005 },
			["Brubru|spineshatter"] = { 2, 2, -26, 692 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 821 },
		},
	},
}

