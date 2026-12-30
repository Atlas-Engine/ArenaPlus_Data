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
	built = 1798642756,
	builtText = "2026-12-30 09:59 AM",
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
			["Mblol|spineshatter"] = { 38, 35, -64, 765 },
			["Guzimir|spineshatter"] = { 34, 34, -24, 765 },
			["Psychapeute|spineshatter"] = { 38, 22, 129, 798 },
			["Zeby|spineshatter"] = { 38, 22, 149, 800 },
			["Crymez|thunderstrike"] = { 29, 27, -56, 868 },
			["Darcula|thunderstrike"] = { 29, 27, -56, 866 },
			["Fbiopenop|spineshatter"] = { 31, 21, 59, 765 },
			["Clivv|spineshatter"] = { 21, 28, -3, 801 },
			["Daisyqt|spineshatter"] = { 21, 28, -3, 800 },
			["Jääkuubik|spineshatter"] = { 28, 17, 74, 765 },
			["Koeter|spineshatter"] = { 24, 19, 19, 912 },
			["Tamár|spineshatter"] = { 24, 19, 30, 913 },
			["Quzy|spineshatter"] = { 17, 23, -19, 962 },
			["Queterror|spineshatter"] = { 14, 18, 33, 994 },
			["Stupidänimal|spineshatter"] = { 14, 18, -83, 1059 },
			["Cizionus|spineshatter"] = { 17, 11, -61, 801 },
			["Pattflynnx|spineshatter"] = { 17, 11, 21, 802 },
			["Forksache|spineshatter"] = { 11, 16, -74, 971 },
			["Nennx|spineshatter"] = { 11, 16, -76, 970 },
			["Nimmsi|thunderstrike"] = { 12, 15, -57, 1022 },
			["Phukkhislife|thunderstrike"] = { 12, 15, -50, 1022 },
			["Nutcracky|spineshatter"] = { 15, 10, 57, 927 },
			["Quernx|spineshatter"] = { 9, 15, -106, 1062 },
			["ßéstcømp|spineshatter"] = { 12, 9, 69, 921 },
			["Fedow|spineshatter"] = { 13, 5, 51, 1162 },
			["Praysx|spineshatter"] = { 11, 6, -109, 1239 },
			["Axays|spineshatter"] = { 10, 6, 14, 878 },
			["Brubru|spineshatter"] = { 9, 7, 86, 860 },
			["Druidcoachxx|spineshatter"] = { 9, 7, 10, 859 },
			["Predatorxd|spineshatter"] = { 13, 3, 48, 1162 },
			["Ilovejade|spineshatter"] = { 11, 4, 15, 1196 },
			["Invinciblexx|spineshatter"] = { 11, 4, 15, 1183 },
			["Baressojr|spineshatter"] = { 10, 4, 58, 927 },
			["Crazybloom|spineshatter"] = { 6, 8, 44, 960 },
			["Onlyswaps|spineshatter"] = { 6, 8, 111, 944 },
			["Venthyr|spineshatter"] = { 10, 4, 66, 925 },
			["Bitemark|spineshatter"] = { 6, 6, 30, 928 },
			["Carrÿ|spineshatter"] = { 6, 6, -40, 927 },
			["Taurenglory|spineshatter"] = { 6, 6, 110, 887 },
			["Temuleo|spineshatter"] = { 7, 5, 19, 944 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 1287 },
			["Zizzap|spineshatter"] = { 7, 5, 41, 1043 },
			["Hoochw|spineshatter"] = { 7, 4, 47, 921 },
			["Oînk|spineshatter"] = { 8, 3, 7, 944 },
			["Ddrop|spineshatter"] = { 6, 4, 3, 1020 },
			["Derssia|spineshatter"] = { 4, 6, -119, 944 },
			["Mâdàrá|spineshatter"] = { 5, 5, -50, 911 },
			["Muttii|spineshatter"] = { 7, 3, 78, 944 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 1314 },
			["Orcabrina|spineshatter"] = { 5, 5, -16, 982 },
			["Perfecxion|spineshatter"] = { 6, 4, 27, 944 },
			["Sákuråßurst|spineshatter"] = { 6, 4, -4, 877 },
			["Sprö|spineshatter"] = { 5, 5, 16, 986 },
			["Sustanøn|spineshatter"] = { 5, 5, -16, 982 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 1287 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 1252 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 1259 },
			["Chimas|spineshatter"] = { 3, 5, -2, 962 },
			["Dogwoman|spineshatter"] = { 3, 5, -73, 1144 },
			["Monstertilin|thunderstrike"] = { 4, 4, -4, 1124 },
			["Nootnoot|spineshatter"] = { 5, 3, -15, 1124 },
			["Papachi|spineshatter"] = { 3, 5, -58, 1201 },
			["Ragebaitgødx|spineshatter"] = { 5, 3, 20, 944 },
			["Realmoist|spineshatter"] = { 5, 3, 20, 944 },
			["Zizzurp|spineshatter"] = { 3, 5, -25, 1124 },
			["Jäädotx|spineshatter"] = { 3, 4, 3, 1160 },
			["Delivers|spineshatter"] = { 1, 5, -20, 1168 },
			["Druidcoachx|spineshatter"] = { 1, 5, -20, 1172 },
			["Fedowjr|spineshatter"] = { 3, 3, -22, 1124 },
			["Saptain|spineshatter"] = { 3, 3, -19, 960 },
			["Enhbeastx|spineshatter"] = { 2, 3, -6, 966 },
			["Krombopulos|spineshatter"] = { 3, 2, 1, 1217 },
			["Notagainqt|spineshatter"] = { 4, 1, 24, 868 },
			["Premier|spineshatter"] = { 2, 3, -18, 966 },
			["Qusy|spineshatter"] = { 3, 2, 22, 1216 },
			["Hxtr|spineshatter"] = { 1, 3, -34, 765 },
			["Wraîth|spineshatter"] = { 1, 3, -28, 765 },
			["Enlightmee|spineshatter"] = { 3, 0, 5, 1148 },
			["Bagladybetty|spineshatter"] = { 2, 0, 10, 1039 },
			["Doko|spineshatter"] = { 2, 0, 26, 1280 },
			["Scratm|spineshatter"] = { 1, 1, -14, 1357 },
			["Walida|spineshatter"] = { 2, 0, 26, 1223 },
		},
		[3] = {
			["Shámanká|spineshatter"] = { 19, 11, 52, 980 },
			["Deadhost|spineshatter"] = { 17, 6, 70, 977 },
			["Ispøved|spineshatter"] = { 17, 6, 19, 967 },
			["Jawata|spineshatter"] = { 17, 6, 81, 985 },
			["Shrektful|spineshatter"] = { 17, 6, 118, 989 },
			["Gøxysham|spineshatter"] = { 1, 13, -266, 1143 },
			["Gøzzie|spineshatter"] = { 3, 9, -185, 1186 },
			["Duradel|spineshatter"] = { 6, 5, -31, 1124 },
			["Judetski|spineshatter"] = { 6, 5, -46, 1124 },
			["Klarnalock|spineshatter"] = { 6, 5, 0, 1124 },
			["Korleonex|spineshatter"] = { 2, 9, -176, 1170 },
			["Pallmallpasi|spineshatter"] = { 6, 5, -31, 1124 },
			["Vanderx|spineshatter"] = { 6, 5, -42, 1133 },
			["Crabzxtrapzx|spineshatter"] = { 7, 3, -54, 1146 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 1265 },
			["Ffardilo|spineshatter"] = { 6, 4, -22, 1123 },
			["Gøxys|spineshatter"] = { 4, 6, -133, 1212 },
			["Instantv|spineshatter"] = { 8, 2, 28, 1062 },
			["Jkrzz|spineshatter"] = { 8, 2, 60, 1124 },
			["Kolorwl|spineshatter"] = { 4, 6, -131, 1124 },
			["Korleone|spineshatter"] = { 3, 7, -147, 1144 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 1231 },
			["Lôlgroundit|spineshatter"] = { 6, 4, 43, 1116 },
			["Qpidqx|spineshatter"] = { 7, 3, 12, 1124 },
			["Ratherlie|spineshatter"] = { 6, 4, -78, 1123 },
			["Shoganai|spineshatter"] = { 6, 4, -78, 1123 },
			["Brucilla|spineshatter"] = { 4, 4, 52, 765 },
			["Iceclimber|spineshatter"] = { 4, 0, 17, 944 },
			["Kvs|spineshatter"] = { 4, 0, 17, 944 },
			["Madti|spineshatter"] = { 4, 0, 17, 944 },
			["Nickezy|spineshatter"] = { 4, 0, 17, 944 },
			["Risa|spineshatter"] = { 4, 0, 17, 944 },
			["Faladrix|spineshatter"] = { 1, 2, -25, 944 },
		},
	},
}

