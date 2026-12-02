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
	built = 1796198367,
	builtText = "2026-12-02 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 22, 24, -96, 585 },
			["Clivv|spineshatter"] = { 21, 21, 18, 470 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 468 },
			["Brubru|spineshatter"] = { 19, 12, 120, 525 },
			["Lorsh|spineshatter"] = { 18, 9, 96, 603 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 625 },
			["Mblol|spineshatter"] = { 13, 10, 1, 560 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 525 },
			["Zalguu|spineshatter"] = { 13, 9, 76, 624 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 525 },
			["Sprö|spineshatter"] = { 10, 9, 13, 525 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 525 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 527 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 705 },
			["Ellilol|thunderstrike"] = { 9, 8, -14, 581 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 521 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 546 },
			["Nudl|spineshatter"] = { 9, 7, 14, 523 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 554 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 621 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 581 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 633 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 507 },
			["Forksache|spineshatter"] = { 6, 7, -38, 580 },
			["Nennx|spineshatter"] = { 6, 7, -9, 580 },
			["Weavex|spineshatter"] = { 6, 6, -30, 525 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 689 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 525 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 654 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 549 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 579 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 525 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 654 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 580 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 525 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 540 },
			["Klissang|spineshatter"] = { 3, 5, -33, 705 },
			["Flobby|spineshatter"] = { 4, 3, 34, 680 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 681 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 590 },
			["Léxington|spineshatter"] = { 1, 2, -18, 472 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 471 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 663 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 659 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 597 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 504 },
			["Palabola|spineshatter"] = { 14, 0, 54, 504 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 631 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 622 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 631 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 628 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 24, -78, 581 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 585 },
			["Brubru|spineshatter"] = { 27, 16, 158, 525 },
			["Lorsh|spineshatter"] = { 27, 16, 61, 603 },
			["Clivv|spineshatter"] = { 21, 21, 18, 470 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 468 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 525 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 527 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 625 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 624 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 521 },
			["Mblol|spineshatter"] = { 13, 10, 1, 560 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 525 },
			["Sprö|spineshatter"] = { 10, 9, 13, 525 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 525 },
			["Delivers|spineshatter"] = { 11, 7, 32, 723 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 705 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 546 },
			["Nudl|spineshatter"] = { 9, 7, 14, 523 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 554 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 621 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 581 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 633 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 507 },
			["Forksache|spineshatter"] = { 6, 7, -38, 580 },
			["Nennx|spineshatter"] = { 6, 7, -9, 580 },
			["Weavex|spineshatter"] = { 6, 6, -30, 525 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 925 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 689 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 842 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 525 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 837 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 885 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 654 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 549 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 579 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 525 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 654 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 580 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 525 },
			["Doko|spineshatter"] = { 6, 3, 15, 758 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 540 },
			["Walida|spineshatter"] = { 6, 3, 15, 758 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 766 },
			["Klissang|spineshatter"] = { 3, 5, -33, 705 },
			["Flobby|spineshatter"] = { 4, 3, 34, 680 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 681 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 590 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 769 },
			["Praysx|spineshatter"] = { 2, 2, -39, 770 },
			["Léxington|spineshatter"] = { 1, 2, -18, 472 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 471 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 663 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 659 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 722 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 790 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 769 },
			["Praysx|spineshatter"] = { 1, 0, 3, 770 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 597 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 504 },
			["Palabola|spineshatter"] = { 14, 0, 54, 504 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 790 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 769 },
			["Praysx|spineshatter"] = { 8, 3, 5, 770 },
			["Scratm|spineshatter"] = { 8, 3, -47, 783 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 631 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 622 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 631 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 628 },
		},
	},
}

