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
	built = 1796223564,
	builtText = "2026-12-02 09:59 AM",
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
			["Ellilol|thunderstrike"] = { 24, 24, -78, 1001 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 1005 },
			["Brubru|spineshatter"] = { 27, 16, 158, 945 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 1023 },
			["Clivv|spineshatter"] = { 21, 21, 18, 890 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 888 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 945 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 947 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 1045 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 1044 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 941 },
			["Mblol|spineshatter"] = { 13, 10, 1, 980 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 945 },
			["Sprö|spineshatter"] = { 10, 9, 13, 945 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 945 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1143 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1125 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 966 },
			["Nudl|spineshatter"] = { 9, 7, 14, 942 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 974 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1041 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1001 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 1053 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 927 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1000 },
			["Nennx|spineshatter"] = { 6, 7, -9, 999 },
			["Weavex|spineshatter"] = { 6, 6, -30, 945 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1345 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1109 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 945 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1305 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1074 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 969 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 999 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 945 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1074 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1000 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 945 },
			["Doko|spineshatter"] = { 6, 3, 15, 1178 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 960 },
			["Walida|spineshatter"] = { 6, 3, 15, 1177 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1186 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1125 },
			["Djznx|thunderstrike"] = { 5, 2, 23, 1262 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1100 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 1257 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1100 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1010 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1189 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1190 },
			["Léxington|spineshatter"] = { 1, 2, -18, 892 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 891 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1083 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1079 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1142 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1210 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1189 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1190 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 1017 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 924 },
			["Palabola|spineshatter"] = { 14, 0, 54, 924 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 1210 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 1189 },
			["Praysx|spineshatter"] = { 8, 3, 5, 1190 },
			["Scratm|spineshatter"] = { 8, 3, -47, 1203 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1051 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1042 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1051 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1048 },
		},
	},
}

