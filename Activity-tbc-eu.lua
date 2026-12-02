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
	built = 1796205562,
	builtText = "2026-12-02 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 21, 18, 590 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 588 },
			["Mblol|spineshatter"] = { 13, 9, 22, 680 },
			["Notagainqt|spineshatter"] = { 13, 9, 22, 645 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 645 },
			["Sprö|spineshatter"] = { 10, 9, 13, 645 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 645 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 647 },
			["Ellilol|thunderstrike"] = { 9, 8, -14, 701 },
			["Shadøwsfall|thunderstrike"] = { 9, 8, -14, 705 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 641 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 666 },
			["Nudl|spineshatter"] = { 9, 7, 14, 642 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 674 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 701 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 627 },
			["Brubru|spineshatter"] = { 7, 6, 43, 645 },
			["Forksache|spineshatter"] = { 6, 7, -38, 700 },
			["Nennx|spineshatter"] = { 6, 7, -9, 699 },
			["Weavex|spineshatter"] = { 6, 6, -30, 645 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 645 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 669 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 699 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 645 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 700 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 645 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 660 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 710 },
			["Léxington|spineshatter"] = { 1, 2, -18, 592 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 591 },
		},
		[3] = {
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 624 },
			["Palabola|spineshatter"] = { 14, 0, 54, 624 },
			["Tchadow|spineshatter"] = { 9, 1, 30, 717 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 24, -78, 701 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 705 },
			["Brubru|spineshatter"] = { 27, 16, 158, 645 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 723 },
			["Clivv|spineshatter"] = { 21, 21, 18, 590 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 588 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 645 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 647 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 745 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 744 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 641 },
			["Mblol|spineshatter"] = { 13, 10, 1, 680 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 645 },
			["Sprö|spineshatter"] = { 10, 9, 13, 645 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 645 },
			["Delivers|spineshatter"] = { 11, 7, 32, 843 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 825 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 666 },
			["Nudl|spineshatter"] = { 9, 7, 14, 642 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 674 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 740 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 701 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 753 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 627 },
			["Forksache|spineshatter"] = { 6, 7, -38, 700 },
			["Nennx|spineshatter"] = { 6, 7, -9, 699 },
			["Weavex|spineshatter"] = { 6, 6, -30, 645 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1045 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 809 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 962 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 645 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 957 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1005 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 774 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 669 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 699 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 645 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 774 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 700 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 645 },
			["Doko|spineshatter"] = { 6, 3, 15, 877 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 660 },
			["Walida|spineshatter"] = { 6, 3, 15, 877 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 886 },
			["Klissang|spineshatter"] = { 3, 5, -33, 825 },
			["Flobby|spineshatter"] = { 4, 3, 34, 800 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 800 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 710 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 889 },
			["Praysx|spineshatter"] = { 2, 2, -39, 890 },
			["Léxington|spineshatter"] = { 1, 2, -18, 592 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 591 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 783 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 779 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 842 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 910 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 889 },
			["Praysx|spineshatter"] = { 1, 0, 3, 890 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 717 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 624 },
			["Palabola|spineshatter"] = { 14, 0, 54, 624 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 910 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 889 },
			["Praysx|spineshatter"] = { 8, 3, 5, 890 },
			["Scratm|spineshatter"] = { 8, 3, -47, 903 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 751 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 742 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 751 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 748 },
		},
	},
}

