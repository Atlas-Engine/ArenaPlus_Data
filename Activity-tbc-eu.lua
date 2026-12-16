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
	built = 1797418759,
	builtText = "2026-12-16 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 62 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 62 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 20, 15, 644 },
			["Daisyqt|spineshatter"] = { 19, 20, 15, 642 },
			["Träkniv|spineshatter"] = { 17, 17, -1, 688 },
			["Vemma|spineshatter"] = { 17, 17, 4, 684 },
			["Brubru|spineshatter"] = { 17, 7, -8, 62 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 674 },
			["Sprö|spineshatter"] = { 14, 6, 101, 640 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 640 },
			["Izabelyrg|spineshatter"] = { 11, 6, 24, 654 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 705 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 705 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 705 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 705 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 525 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 705 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 705 },
			["Kugellblitz|spineshatter"] = { 1, 3, -48, 705 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 624 },
			["Lôlgroundit|spineshatter"] = { 1, 0, 7, 590 },
			["Nutcracky|spineshatter"] = { 0, 1, -15, 705 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 711 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 712 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 704 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 705 },
			["Palabola|spineshatter"] = { 25, 1, 83, 705 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 705 },
			["Vemma|spineshatter"] = { 1, 0, 0, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 644 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 642 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 688 },
			["Vemma|spineshatter"] = { 19, 22, -32, 684 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 654 },
			["Brubru|spineshatter"] = { 17, 7, -8, 62 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 674 },
			["Quernx|spineshatter"] = { 12, 9, -20, 801 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 800 },
			["Sprö|spineshatter"] = { 14, 6, 101, 640 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 640 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 887 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 885 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 782 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 936 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 705 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 770 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 821 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 822 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 705 },
			["Forksache|spineshatter"] = { 7, 6, 11, 772 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 857 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 590 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 928 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 859 },
			["Nennx|spineshatter"] = { 7, 6, 5, 772 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 817 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 927 },
			["Firles|spineshatter"] = { 6, 6, -40, 969 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 961 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 705 },
			["Skullords|spineshatter"] = { 10, 2, 10, 1065 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 885 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 801 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 882 },
			["Delivers|spineshatter"] = { 8, 3, 29, 885 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1024 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 705 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 705 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 857 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 705 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 525 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 841 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 842 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 839 },
			["Doko|spineshatter"] = { 5, 4, 6, 970 },
			["Walida|spineshatter"] = { 5, 4, 6, 920 },
			["Luxani|spineshatter"] = { 6, 2, 43, 885 },
			["Weavex|spineshatter"] = { 6, 2, 47, 885 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 705 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 705 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 885 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 941 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 842 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 624 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 793 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1065 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1175 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 711 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 712 },
			["Brubru|spineshatter"] = { 3, 0, 12, 885 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 885 },
			["Palabola|spineshatter"] = { 3, 0, 12, 885 },
			["Vemma|spineshatter"] = { 1, 2, -26, 885 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 885 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 885 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 885 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 704 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 705 },
			["Palabola|spineshatter"] = { 25, 1, 83, 705 },
			["Glk|spineshatter"] = { 9, 1, 27, 930 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 705 },
			["Vemma|spineshatter"] = { 1, 1, -17, 705 },
		},
	},
}

