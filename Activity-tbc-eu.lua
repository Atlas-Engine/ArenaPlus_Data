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
	built = 1796201965,
	builtText = "2026-12-02 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 21, 18, 530 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 528 },
			["Mblol|spineshatter"] = { 13, 9, 22, 620 },
			["Notagainqt|spineshatter"] = { 13, 9, 22, 585 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 585 },
			["Sprö|spineshatter"] = { 10, 9, 13, 585 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 585 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 587 },
			["Ellilol|thunderstrike"] = { 9, 8, -14, 641 },
			["Shadøwsfall|thunderstrike"] = { 9, 8, -14, 645 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 581 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 606 },
			["Lyswr|spineshatter"] = { 8, 8, 30, 685 },
			["Nudl|spineshatter"] = { 9, 7, 14, 582 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 614 },
			["Zalguu|spineshatter"] = { 8, 8, 30, 684 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 681 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 641 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 567 },
			["Brubru|spineshatter"] = { 7, 6, 43, 585 },
			["Forksache|spineshatter"] = { 6, 7, -38, 640 },
			["Lorsh|spineshatter"] = { 7, 6, 26, 663 },
			["Nennx|spineshatter"] = { 6, 7, -9, 639 },
			["Itsrng|spineshatter"] = { 6, 6, 81, 693 },
			["Weavex|spineshatter"] = { 6, 6, -30, 585 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 585 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 609 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 639 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 585 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 640 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 585 },
			["Orcabrina|spineshatter"] = { 6, 3, 11, 714 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 600 },
			["Sustanøn|spineshatter"] = { 6, 3, 10, 714 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 650 },
			["Léxington|spineshatter"] = { 1, 2, -18, 532 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 531 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 719 },
		},
		[3] = {
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 564 },
			["Palabola|spineshatter"] = { 14, 0, 54, 564 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 691 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 682 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 691 },
			["Tchadow|spineshatter"] = { 9, 1, 30, 657 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 688 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 24, -78, 641 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 645 },
			["Brubru|spineshatter"] = { 27, 16, 158, 585 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 663 },
			["Clivv|spineshatter"] = { 21, 21, 18, 530 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 528 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 585 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 587 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 685 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 684 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 581 },
			["Mblol|spineshatter"] = { 13, 10, 1, 620 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 585 },
			["Sprö|spineshatter"] = { 10, 9, 13, 585 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 585 },
			["Delivers|spineshatter"] = { 11, 7, 32, 783 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 765 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 606 },
			["Nudl|spineshatter"] = { 9, 7, 14, 582 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 614 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 681 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 641 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 693 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 567 },
			["Forksache|spineshatter"] = { 6, 7, -38, 640 },
			["Nennx|spineshatter"] = { 6, 7, -9, 639 },
			["Weavex|spineshatter"] = { 6, 6, -30, 585 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 985 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 749 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 902 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 585 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 897 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 945 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 714 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 609 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 639 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 585 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 714 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 640 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 585 },
			["Doko|spineshatter"] = { 6, 3, 15, 818 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 600 },
			["Walida|spineshatter"] = { 6, 3, 15, 817 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 826 },
			["Klissang|spineshatter"] = { 3, 5, -33, 765 },
			["Flobby|spineshatter"] = { 4, 3, 34, 740 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 740 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 650 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 829 },
			["Praysx|spineshatter"] = { 2, 2, -39, 830 },
			["Léxington|spineshatter"] = { 1, 2, -18, 532 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 531 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 723 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 719 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 782 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 850 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 829 },
			["Praysx|spineshatter"] = { 1, 0, 3, 830 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 657 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 564 },
			["Palabola|spineshatter"] = { 14, 0, 54, 564 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 850 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 829 },
			["Praysx|spineshatter"] = { 8, 3, 5, 830 },
			["Scratm|spineshatter"] = { 8, 3, -47, 843 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 691 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 682 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 691 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 688 },
		},
	},
}

