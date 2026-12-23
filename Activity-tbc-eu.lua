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
	built = 1798027160,
	builtText = "2026-12-23 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 11, -32, 640 },
			["Daisyqt|spineshatter"] = { 8, 11, -32, 641 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 644 },
			["Mblol|spineshatter"] = { 14, 5, 69, 639 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 715 },
			["Firles|spineshatter"] = { 3, 3, -9, 714 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 3, 715 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 1, 1, -14, 632 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 25, 1, 639 },
			["Clivv|spineshatter"] = { 19, 28, -75, 640 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 641 },
			["Kugellblitz|spineshatter"] = { 16, 22, -110, 816 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 891 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 925 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 927 },
			["Psychapeute|spineshatter"] = { 20, 11, -39, 817 },
			["Zeby|spineshatter"] = { 16, 13, -206, 835 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 945 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 823 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 867 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 971 },
			["Quzy|spineshatter"] = { 11, 14, -177, 903 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 971 },
			["Brubru|spineshatter"] = { 15, 9, 132, 786 },
			["Qusy|spineshatter"] = { 11, 13, -142, 824 },
			["Firles|spineshatter"] = { 13, 10, -18, 714 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 1020 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 715 },
			["Queterror|spineshatter"] = { 10, 13, 83, 765 },
			["Nimmsi|thunderstrike"] = { 14, 8, 85, 1062 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 859 },
			["Phukkhislife|thunderstrike"] = { 14, 8, 97, 1062 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 827 },
			["Syztem|spineshatter"] = { 8, 12, -71, 890 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 961 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 644 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 994 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 985 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 1021 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 1043 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 799 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 968 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 798 },
			["Nutcracky|spineshatter"] = { 7, 9, 8, 930 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 799 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 918 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 914 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 735 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 735 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1059 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 1222 },
			["Delivers|spineshatter"] = { 7, 4, 47, 982 },
			["Doko|spineshatter"] = { 4, 7, -60, 1001 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1002 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1098 },
			["Thanora|spineshatter"] = { 7, 4, -8, 1222 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 765 },
			["Walida|spineshatter"] = { 4, 7, -60, 999 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 765 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 765 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 878 },
			["Lotorx|spineshatter"] = { 8, 2, 26, 1048 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1073 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 945 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 715 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 765 },
			["Weavex|spineshatter"] = { 3, 7, -23, 945 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 898 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 812 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 937 },
			["Elumge|spineshatter"] = { 3, 5, -52, 721 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 937 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 945 },
			["Intent|spineshatter"] = { 3, 5, -41, 721 },
			["Isityou|spineshatter"] = { 3, 5, -7, 930 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1092 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1017 },
			["Forksache|spineshatter"] = { 6, 1, 66, 871 },
			["Nennx|spineshatter"] = { 6, 1, 65, 871 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 936 },
			["Zanven|spineshatter"] = { 3, 3, 15, 906 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1001 },
			["Empted|thunderstrike"] = { 0, 5, -36, 1274 },
			["Fedow|spineshatter"] = { 2, 3, -13, 945 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 1281 },
			["Leekar|spineshatter"] = { 1, 4, -49, 945 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 993 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 1196 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1097 },
			["Anla|spineshatter"] = { 4, 0, 34, 945 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 945 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 1277 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 1196 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1079 },
			["Scratm|spineshatter"] = { 2, 2, -22, 945 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1125 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 1269 },
			["Sprö|spineshatter"] = { 3, 0, 37, 765 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 765 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 765 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 765 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 927 },
			["Vemma|spineshatter"] = { 1, 0, 6, 891 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 787 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 786 },
			["Glk|spineshatter"] = { 10, 0, 57, 945 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 782 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 763 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 945 },
			["Brubru|spineshatter"] = { 2, 2, -26, 632 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 761 },
		},
	},
}

