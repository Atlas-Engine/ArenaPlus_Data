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
	built = 1798649962,
	builtText = "2026-12-30 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lomius|spineshatter"] = { 2, 1, 3, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lomius|spineshatter"] = { 2, 1, 3, 77 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lomius|spineshatter"] = { 2, 1, 3, 77 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 38, 35, -64, 885 },
			["Guzimir|spineshatter"] = { 34, 34, -24, 885 },
			["Psychapeute|spineshatter"] = { 38, 22, 129, 918 },
			["Zeby|spineshatter"] = { 38, 22, 149, 921 },
			["Crymez|thunderstrike"] = { 29, 27, -56, 988 },
			["Darcula|thunderstrike"] = { 29, 27, -56, 986 },
			["Fbiopenop|spineshatter"] = { 31, 21, 59, 885 },
			["Clivv|spineshatter"] = { 21, 28, -3, 921 },
			["Daisyqt|spineshatter"] = { 21, 28, -3, 920 },
			["Jääkuubik|spineshatter"] = { 28, 17, 74, 885 },
			["Koeter|spineshatter"] = { 24, 19, 19, 1032 },
			["Tamár|spineshatter"] = { 24, 19, 30, 1033 },
			["Quzy|spineshatter"] = { 17, 23, -19, 1082 },
			["Queterror|spineshatter"] = { 14, 18, 33, 1114 },
			["Stupidänimal|spineshatter"] = { 14, 18, -83, 1179 },
			["Cizionus|spineshatter"] = { 17, 11, -61, 921 },
			["Pattflynnx|spineshatter"] = { 17, 11, 21, 922 },
			["Forksache|spineshatter"] = { 11, 16, -74, 1091 },
			["Nennx|spineshatter"] = { 11, 16, -76, 1090 },
			["Nimmsi|thunderstrike"] = { 12, 15, -57, 1142 },
			["Phukkhislife|thunderstrike"] = { 12, 15, -50, 1142 },
			["Quernx|spineshatter"] = { 9, 15, -106, 1182 },
			["ßéstcømp|spineshatter"] = { 12, 9, 69, 1041 },
			["Nutcracky|spineshatter"] = { 11, 8, 32, 1047 },
			["Fedow|spineshatter"] = { 13, 5, 51, 1282 },
			["Praysx|spineshatter"] = { 11, 6, -109, 1359 },
			["Axays|spineshatter"] = { 10, 6, 14, 998 },
			["Brubru|spineshatter"] = { 9, 7, 86, 980 },
			["Druidcoachxx|spineshatter"] = { 9, 7, 10, 979 },
			["Predatorxd|spineshatter"] = { 13, 3, 48, 1282 },
			["Ilovejade|spineshatter"] = { 11, 4, 15, 1316 },
			["Invinciblexx|spineshatter"] = { 11, 4, 15, 1303 },
			["Baressojr|spineshatter"] = { 10, 4, 58, 1047 },
			["Crazybloom|spineshatter"] = { 6, 8, 44, 1080 },
			["Onlyswaps|spineshatter"] = { 6, 8, 111, 1064 },
			["Venthyr|spineshatter"] = { 10, 4, 66, 1045 },
			["Bitemark|spineshatter"] = { 6, 6, 30, 1048 },
			["Carrÿ|spineshatter"] = { 6, 6, -40, 1047 },
			["Taurenglory|spineshatter"] = { 6, 6, 110, 1007 },
			["Temuleo|spineshatter"] = { 7, 5, 19, 1064 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 1407 },
			["Zizzap|spineshatter"] = { 7, 5, 41, 1163 },
			["Hoochw|spineshatter"] = { 7, 4, 47, 1041 },
			["Oînk|spineshatter"] = { 8, 3, 7, 1064 },
			["Ddrop|spineshatter"] = { 6, 4, 3, 1140 },
			["Derssia|spineshatter"] = { 4, 6, -119, 1064 },
			["Mâdàrá|spineshatter"] = { 5, 5, -50, 1031 },
			["Muttii|spineshatter"] = { 7, 3, 78, 1064 },
			["Orcabrina|spineshatter"] = { 5, 5, -16, 1102 },
			["Perfecxion|spineshatter"] = { 6, 4, 27, 1064 },
			["Sákuråßurst|spineshatter"] = { 6, 4, -4, 997 },
			["Sprö|spineshatter"] = { 5, 5, 16, 1107 },
			["Sustanøn|spineshatter"] = { 5, 5, -16, 1102 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 1407 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 1373 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 1379 },
			["Chimas|spineshatter"] = { 3, 5, -2, 1082 },
			["Monstertilin|thunderstrike"] = { 4, 4, -4, 1244 },
			["Nootnoot|spineshatter"] = { 5, 3, -15, 1244 },
			["Papachi|spineshatter"] = { 3, 5, -58, 1321 },
			["Ragebaitgødx|spineshatter"] = { 5, 3, 20, 1064 },
			["Realmoist|spineshatter"] = { 5, 3, 20, 1064 },
			["Zizzurp|spineshatter"] = { 3, 5, -25, 1244 },
			["Jäädotx|spineshatter"] = { 3, 4, 3, 1280 },
			["Delivers|spineshatter"] = { 1, 5, -20, 1288 },
			["Druidcoachx|spineshatter"] = { 1, 5, -20, 1292 },
			["Saptain|spineshatter"] = { 3, 3, -19, 1080 },
			["Enhbeastx|spineshatter"] = { 2, 3, -6, 1087 },
			["Krombopulos|spineshatter"] = { 3, 2, 1, 1337 },
			["Notagainqt|spineshatter"] = { 4, 1, 24, 988 },
			["Premier|spineshatter"] = { 2, 3, -18, 1086 },
			["Qusy|spineshatter"] = { 3, 2, 22, 1336 },
			["Hxtr|spineshatter"] = { 1, 3, -34, 885 },
			["Wraîth|spineshatter"] = { 1, 3, -28, 885 },
			["Dogwoman|spineshatter"] = { 1, 2, -28, 1265 },
			["Enlightmee|spineshatter"] = { 3, 0, 5, 1268 },
			["Fedowjr|spineshatter"] = { 1, 2, -21, 1244 },
			["Lomius|spineshatter"] = { 2, 1, 3, 77 },
			["Bagladybetty|spineshatter"] = { 2, 0, 10, 1159 },
			["Doko|spineshatter"] = { 2, 0, 26, 1400 },
			["Walida|spineshatter"] = { 2, 0, 26, 1343 },
			["Myrtilles|spineshatter"] = { 1, 0, 10, 1434 },
		},
		[3] = {
			["Shámanká|spineshatter"] = { 19, 11, 52, 1100 },
			["Deadhost|spineshatter"] = { 17, 6, 70, 1097 },
			["Ispøved|spineshatter"] = { 17, 6, 19, 1087 },
			["Jawata|spineshatter"] = { 17, 6, 81, 1105 },
			["Shrektful|spineshatter"] = { 17, 6, 118, 1110 },
			["Gøxysham|spineshatter"] = { 1, 13, -266, 1264 },
			["Gøzzie|spineshatter"] = { 3, 9, -185, 1306 },
			["Duradel|spineshatter"] = { 6, 5, -31, 1244 },
			["Judetski|spineshatter"] = { 6, 5, -46, 1244 },
			["Klarnalock|spineshatter"] = { 6, 5, 0, 1244 },
			["Korleonex|spineshatter"] = { 2, 9, -176, 1290 },
			["Pallmallpasi|spineshatter"] = { 6, 5, -31, 1244 },
			["Vanderx|spineshatter"] = { 6, 5, -42, 1253 },
			["Crabzxtrapzx|spineshatter"] = { 7, 3, -54, 1266 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 1385 },
			["Ffardilo|spineshatter"] = { 6, 4, -22, 1243 },
			["Gøxys|spineshatter"] = { 4, 6, -133, 1332 },
			["Instantv|spineshatter"] = { 8, 2, 28, 1182 },
			["Jkrzz|spineshatter"] = { 8, 2, 60, 1244 },
			["Kolorwl|spineshatter"] = { 4, 6, -131, 1244 },
			["Korleone|spineshatter"] = { 3, 7, -147, 1264 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 1351 },
			["Lôlgroundit|spineshatter"] = { 6, 4, 43, 1237 },
			["Qpidqx|spineshatter"] = { 7, 3, 12, 1244 },
			["Ratherlie|spineshatter"] = { 6, 4, -78, 1243 },
			["Shoganai|spineshatter"] = { 6, 4, -78, 1243 },
			["Brucilla|spineshatter"] = { 4, 4, 52, 885 },
			["Iceclimber|spineshatter"] = { 4, 0, 17, 1064 },
			["Kvs|spineshatter"] = { 4, 0, 17, 1064 },
			["Madti|spineshatter"] = { 4, 0, 17, 1064 },
			["Nickezy|spineshatter"] = { 4, 0, 17, 1064 },
			["Risa|spineshatter"] = { 4, 0, 17, 1064 },
			["Faladrix|spineshatter"] = { 1, 2, -25, 1064 },
		},
	},
}

