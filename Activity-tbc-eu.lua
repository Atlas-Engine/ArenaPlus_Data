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
	built = 1796212758,
	builtText = "2026-12-02 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 6, 2, 31, 710 },
			["Daisyqt|spineshatter"] = { 6, 2, 31, 708 },
			["Léxington|spineshatter"] = { 1, 2, -18, 711 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 711 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 24, -78, 821 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 825 },
			["Brubru|spineshatter"] = { 27, 16, 158, 765 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 843 },
			["Clivv|spineshatter"] = { 21, 21, 18, 710 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 708 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 765 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 767 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 865 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 864 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 761 },
			["Mblol|spineshatter"] = { 13, 10, 1, 800 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 765 },
			["Sprö|spineshatter"] = { 10, 9, 13, 765 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 765 },
			["Delivers|spineshatter"] = { 11, 7, 32, 963 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 945 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 786 },
			["Nudl|spineshatter"] = { 9, 7, 14, 762 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 794 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 860 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 821 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 873 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 747 },
			["Forksache|spineshatter"] = { 6, 7, -38, 819 },
			["Nennx|spineshatter"] = { 6, 7, -9, 819 },
			["Weavex|spineshatter"] = { 6, 6, -30, 765 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1165 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 929 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 1082 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 765 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 1077 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1125 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 893 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 789 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 818 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 765 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 894 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 820 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 765 },
			["Doko|spineshatter"] = { 6, 3, 15, 997 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 779 },
			["Walida|spineshatter"] = { 6, 3, 15, 997 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1006 },
			["Klissang|spineshatter"] = { 3, 5, -33, 945 },
			["Flobby|spineshatter"] = { 4, 3, 34, 920 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 920 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 829 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1009 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1010 },
			["Léxington|spineshatter"] = { 1, 2, -18, 711 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 711 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 903 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 899 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 962 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1030 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1009 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1010 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 837 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 744 },
			["Palabola|spineshatter"] = { 14, 0, 54, 743 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 1030 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 1009 },
			["Praysx|spineshatter"] = { 8, 3, 5, 1010 },
			["Scratm|spineshatter"] = { 8, 3, -47, 1023 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 871 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 862 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 870 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 867 },
		},
	},
}

