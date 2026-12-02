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
	built = 1796216357,
	builtText = "2026-12-02 07:59 AM",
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
			["Ellilol|thunderstrike"] = { 24, 24, -78, 881 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 885 },
			["Brubru|spineshatter"] = { 27, 16, 158, 825 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 903 },
			["Clivv|spineshatter"] = { 21, 21, 18, 770 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 767 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 825 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 827 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 925 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 924 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 821 },
			["Mblol|spineshatter"] = { 13, 10, 1, 860 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 825 },
			["Sprö|spineshatter"] = { 10, 9, 13, 825 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 825 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1023 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1005 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 846 },
			["Nudl|spineshatter"] = { 9, 7, 14, 822 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 854 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 920 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 881 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 933 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 807 },
			["Forksache|spineshatter"] = { 6, 7, -38, 879 },
			["Nennx|spineshatter"] = { 6, 7, -9, 879 },
			["Weavex|spineshatter"] = { 6, 6, -30, 825 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1225 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 989 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 1142 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 825 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 1137 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1185 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 953 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 849 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 878 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 825 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 954 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 880 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 825 },
			["Doko|spineshatter"] = { 6, 3, 15, 1057 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 839 },
			["Walida|spineshatter"] = { 6, 3, 15, 1057 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1066 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1005 },
			["Flobby|spineshatter"] = { 4, 3, 34, 980 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 980 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 889 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1069 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1070 },
			["Léxington|spineshatter"] = { 1, 2, -18, 771 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 771 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 963 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 959 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1022 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1090 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1069 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1070 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 897 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 804 },
			["Palabola|spineshatter"] = { 14, 0, 54, 803 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 1090 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 1069 },
			["Praysx|spineshatter"] = { 8, 3, 5, 1070 },
			["Scratm|spineshatter"] = { 8, 3, -47, 1083 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 931 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 922 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 930 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 927 },
		},
	},
}

