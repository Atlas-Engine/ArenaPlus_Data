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
	built = 1797433156,
	builtText = "2026-12-16 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 302 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 4, -25, 302 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 884 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 882 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 928 },
			["Vemma|spineshatter"] = { 19, 22, -32, 924 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 894 },
			["Brubru|spineshatter"] = { 17, 7, -8, 302 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 914 },
			["Quernx|spineshatter"] = { 12, 9, -20, 1041 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 1040 },
			["Sprö|spineshatter"] = { 14, 6, 101, 880 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 880 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1127 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1125 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 1022 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 1176 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 945 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1010 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1061 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1062 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 945 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1012 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 1097 },
			["Lôlgroundit|spineshatter"] = { 7, 6, 13, 830 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1168 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 1098 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1012 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 1057 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1167 },
			["Firles|spineshatter"] = { 6, 6, -40, 1209 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1201 },
			["Kugellblitz|spineshatter"] = { 6, 6, -48, 945 },
			["Skullords|spineshatter"] = { 10, 2, 10, 1305 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1125 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1041 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1122 },
			["Delivers|spineshatter"] = { 8, 3, 29, 1125 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1264 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 945 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 945 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1097 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 945 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 765 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1081 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1082 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1079 },
			["Doko|spineshatter"] = { 5, 4, 6, 1210 },
			["Walida|spineshatter"] = { 5, 4, 6, 1160 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1125 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1125 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 945 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 945 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1125 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1181 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1082 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 864 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1033 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1305 },
			["Saptain|spineshatter"] = { 2, 1, 16, 1415 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 951 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 952 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1125 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1125 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1125 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1125 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1125 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1125 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1125 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 944 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 945 },
			["Palabola|spineshatter"] = { 25, 1, 83, 945 },
			["Glk|spineshatter"] = { 9, 1, 27, 1170 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 945 },
			["Vemma|spineshatter"] = { 1, 1, -17, 945 },
		},
	},
}

