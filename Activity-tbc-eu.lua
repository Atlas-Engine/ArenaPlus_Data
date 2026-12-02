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
	built = 1796219965,
	builtText = "2026-12-02 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 24, -78, 941 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 945 },
			["Brubru|spineshatter"] = { 27, 16, 158, 885 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 963 },
			["Clivv|spineshatter"] = { 21, 21, 18, 830 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 828 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 885 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 887 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 985 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 984 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 881 },
			["Mblol|spineshatter"] = { 13, 10, 1, 920 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 885 },
			["Sprö|spineshatter"] = { 10, 9, 13, 885 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 885 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1083 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1065 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 906 },
			["Nudl|spineshatter"] = { 9, 7, 14, 882 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 914 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 981 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 941 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 993 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 867 },
			["Forksache|spineshatter"] = { 6, 7, -38, 940 },
			["Nennx|spineshatter"] = { 6, 7, -9, 939 },
			["Weavex|spineshatter"] = { 6, 6, -30, 885 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1285 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1049 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 1202 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 885 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 1197 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1245 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1014 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 909 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 939 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 885 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1014 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 940 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 885 },
			["Doko|spineshatter"] = { 6, 3, 15, 1118 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 900 },
			["Walida|spineshatter"] = { 6, 3, 15, 1117 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1126 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1065 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1040 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1040 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 950 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1129 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1130 },
			["Léxington|spineshatter"] = { 1, 2, -18, 832 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 831 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1023 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1019 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1082 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1150 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1129 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1130 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 957 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 864 },
			["Palabola|spineshatter"] = { 14, 0, 54, 864 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 1150 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 1129 },
			["Praysx|spineshatter"] = { 8, 3, 5, 1130 },
			["Scratm|spineshatter"] = { 8, 3, -47, 1143 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 991 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 982 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 991 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 988 },
		},
	},
}

