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
	built = 1798037965,
	builtText = "2026-12-23 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 25, 1, 819 },
			["Clivv|spineshatter"] = { 19, 28, -75, 820 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 821 },
			["Kugellblitz|spineshatter"] = { 16, 22, -110, 996 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 1071 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1105 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 1107 },
			["Psychapeute|spineshatter"] = { 20, 11, -39, 997 },
			["Zeby|spineshatter"] = { 16, 13, -206, 1015 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1125 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 1003 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 1047 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1151 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1083 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1151 },
			["Brubru|spineshatter"] = { 15, 9, 132, 966 },
			["Qusy|spineshatter"] = { 11, 13, -142, 1004 },
			["Firles|spineshatter"] = { 13, 10, -18, 894 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 1200 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 895 },
			["Queterror|spineshatter"] = { 10, 13, 83, 945 },
			["Nimmsi|thunderstrike"] = { 14, 8, 85, 1242 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 1039 },
			["Phukkhislife|thunderstrike"] = { 14, 8, 97, 1242 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 1007 },
			["Syztem|spineshatter"] = { 8, 12, -71, 1070 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 1141 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 824 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1174 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 1165 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 1201 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 1223 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 979 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1148 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 978 },
			["Nutcracky|spineshatter"] = { 7, 9, 8, 1110 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 979 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1098 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1094 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 915 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 916 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1239 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1163 },
			["Doko|spineshatter"] = { 4, 7, -60, 1181 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1182 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1278 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 945 },
			["Walida|spineshatter"] = { 4, 7, -60, 1179 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 945 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 945 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1058 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1253 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1125 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 895 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 945 },
			["Weavex|spineshatter"] = { 3, 7, -23, 1125 },
			["Cyklarn|spineshatter"] = { 6, 3, 15, 1402 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1078 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 993 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1117 },
			["Elumge|spineshatter"] = { 3, 5, -52, 901 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1117 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1125 },
			["Intent|spineshatter"] = { 3, 5, -41, 901 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1110 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1272 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1197 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1051 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1051 },
			["Thanora|spineshatter"] = { 6, 1, 13, 1402 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1116 },
			["Lotorx|spineshatter"] = { 4, 2, -2, 1228 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1086 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1181 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1125 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1125 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1173 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 1376 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1277 },
			["Anla|spineshatter"] = { 4, 0, 34, 1125 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1125 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 1376 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1260 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1125 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1305 },
			["Sprö|spineshatter"] = { 3, 0, 37, 945 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 945 },
			["Bratly|spineshatter"] = { 0, 1, -22, 44 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 945 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 945 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1107 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1071 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 967 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 966 },
			["Glk|spineshatter"] = { 10, 0, 57, 1125 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 962 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 943 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1125 },
			["Brubru|spineshatter"] = { 2, 2, -26, 812 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 941 },
		},
	},
}

