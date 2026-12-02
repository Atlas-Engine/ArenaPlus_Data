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
	built = 1796209156,
	builtText = "2026-12-02 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 21, 18, 650 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 647 },
			["Notagainqt|spineshatter"] = { 13, 9, 22, 705 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 705 },
			["Sprö|spineshatter"] = { 10, 9, 13, 705 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 705 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 707 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 701 },
			["Nudl|spineshatter"] = { 9, 7, 14, 702 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 687 },
			["Brubru|spineshatter"] = { 7, 6, 43, 705 },
			["Weavex|spineshatter"] = { 6, 6, -30, 705 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 705 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 705 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 705 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 719 },
			["Léxington|spineshatter"] = { 1, 2, -18, 651 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 651 },
		},
		[3] = {
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 683 },
			["Palabola|spineshatter"] = { 14, 0, 54, 683 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 24, -78, 761 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 765 },
			["Brubru|spineshatter"] = { 27, 16, 158, 705 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 783 },
			["Clivv|spineshatter"] = { 21, 21, 18, 650 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 647 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 705 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 707 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 805 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 804 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 701 },
			["Mblol|spineshatter"] = { 13, 10, 1, 740 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 705 },
			["Sprö|spineshatter"] = { 10, 9, 13, 705 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 705 },
			["Delivers|spineshatter"] = { 11, 7, 32, 903 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 885 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 726 },
			["Nudl|spineshatter"] = { 9, 7, 14, 702 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 734 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 800 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 761 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 813 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 687 },
			["Forksache|spineshatter"] = { 6, 7, -38, 759 },
			["Nennx|spineshatter"] = { 6, 7, -9, 759 },
			["Weavex|spineshatter"] = { 6, 6, -30, 705 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1105 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 869 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 1022 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 705 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 1017 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1065 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 833 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 729 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 758 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 705 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 834 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 760 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 705 },
			["Doko|spineshatter"] = { 6, 3, 15, 937 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 719 },
			["Walida|spineshatter"] = { 6, 3, 15, 937 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 946 },
			["Klissang|spineshatter"] = { 3, 5, -33, 885 },
			["Flobby|spineshatter"] = { 4, 3, 34, 860 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 860 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 769 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 949 },
			["Praysx|spineshatter"] = { 2, 2, -39, 950 },
			["Léxington|spineshatter"] = { 1, 2, -18, 651 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 651 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 843 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 839 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 902 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 970 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 949 },
			["Praysx|spineshatter"] = { 1, 0, 3, 950 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 777 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 683 },
			["Palabola|spineshatter"] = { 14, 0, 54, 683 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 970 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 949 },
			["Praysx|spineshatter"] = { 8, 3, 5, 950 },
			["Scratm|spineshatter"] = { 8, 3, -47, 963 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 810 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 802 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 810 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 807 },
		},
	},
}

