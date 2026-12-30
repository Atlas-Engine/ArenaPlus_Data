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
	built = 1798646359,
	builtText = "2026-12-30 10:59 AM",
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
			["Mblol|spineshatter"] = { 38, 35, -64, 825 },
			["Guzimir|spineshatter"] = { 34, 34, -24, 825 },
			["Psychapeute|spineshatter"] = { 38, 22, 129, 858 },
			["Zeby|spineshatter"] = { 38, 22, 149, 860 },
			["Crymez|thunderstrike"] = { 29, 27, -56, 928 },
			["Darcula|thunderstrike"] = { 29, 27, -56, 926 },
			["Fbiopenop|spineshatter"] = { 31, 21, 59, 825 },
			["Clivv|spineshatter"] = { 21, 28, -3, 861 },
			["Daisyqt|spineshatter"] = { 21, 28, -3, 860 },
			["Jääkuubik|spineshatter"] = { 28, 17, 74, 825 },
			["Koeter|spineshatter"] = { 24, 19, 19, 972 },
			["Tamár|spineshatter"] = { 24, 19, 30, 973 },
			["Quzy|spineshatter"] = { 17, 23, -19, 1022 },
			["Queterror|spineshatter"] = { 14, 18, 33, 1054 },
			["Stupidänimal|spineshatter"] = { 14, 18, -83, 1119 },
			["Cizionus|spineshatter"] = { 17, 11, -61, 861 },
			["Pattflynnx|spineshatter"] = { 17, 11, 21, 862 },
			["Forksache|spineshatter"] = { 11, 16, -74, 1031 },
			["Nennx|spineshatter"] = { 11, 16, -76, 1030 },
			["Nimmsi|thunderstrike"] = { 12, 15, -57, 1082 },
			["Phukkhislife|thunderstrike"] = { 12, 15, -50, 1082 },
			["Nutcracky|spineshatter"] = { 15, 10, 57, 987 },
			["Quernx|spineshatter"] = { 9, 15, -106, 1122 },
			["ßéstcømp|spineshatter"] = { 12, 9, 69, 981 },
			["Fedow|spineshatter"] = { 13, 5, 51, 1222 },
			["Praysx|spineshatter"] = { 11, 6, -109, 1299 },
			["Axays|spineshatter"] = { 10, 6, 14, 938 },
			["Brubru|spineshatter"] = { 9, 7, 86, 920 },
			["Druidcoachxx|spineshatter"] = { 9, 7, 10, 919 },
			["Predatorxd|spineshatter"] = { 13, 3, 48, 1222 },
			["Ilovejade|spineshatter"] = { 11, 4, 15, 1256 },
			["Invinciblexx|spineshatter"] = { 11, 4, 15, 1243 },
			["Baressojr|spineshatter"] = { 10, 4, 58, 987 },
			["Crazybloom|spineshatter"] = { 6, 8, 44, 1020 },
			["Onlyswaps|spineshatter"] = { 6, 8, 111, 1004 },
			["Venthyr|spineshatter"] = { 10, 4, 66, 985 },
			["Bitemark|spineshatter"] = { 6, 6, 30, 988 },
			["Carrÿ|spineshatter"] = { 6, 6, -40, 987 },
			["Taurenglory|spineshatter"] = { 6, 6, 110, 947 },
			["Temuleo|spineshatter"] = { 7, 5, 19, 1004 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 1347 },
			["Zizzap|spineshatter"] = { 7, 5, 41, 1103 },
			["Hoochw|spineshatter"] = { 7, 4, 47, 981 },
			["Oînk|spineshatter"] = { 8, 3, 7, 1004 },
			["Ddrop|spineshatter"] = { 6, 4, 3, 1080 },
			["Derssia|spineshatter"] = { 4, 6, -119, 1004 },
			["Mâdàrá|spineshatter"] = { 5, 5, -50, 971 },
			["Muttii|spineshatter"] = { 7, 3, 78, 1004 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 1374 },
			["Orcabrina|spineshatter"] = { 5, 5, -16, 1042 },
			["Perfecxion|spineshatter"] = { 6, 4, 27, 1004 },
			["Sákuråßurst|spineshatter"] = { 6, 4, -4, 937 },
			["Sprö|spineshatter"] = { 5, 5, 16, 1046 },
			["Sustanøn|spineshatter"] = { 5, 5, -16, 1042 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 1347 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 1313 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 1319 },
			["Chimas|spineshatter"] = { 3, 5, -2, 1022 },
			["Dogwoman|spineshatter"] = { 3, 5, -73, 1204 },
			["Monstertilin|thunderstrike"] = { 4, 4, -4, 1184 },
			["Nootnoot|spineshatter"] = { 5, 3, -15, 1184 },
			["Papachi|spineshatter"] = { 3, 5, -58, 1261 },
			["Ragebaitgødx|spineshatter"] = { 5, 3, 20, 1004 },
			["Realmoist|spineshatter"] = { 5, 3, 20, 1004 },
			["Zizzurp|spineshatter"] = { 3, 5, -25, 1184 },
			["Jäädotx|spineshatter"] = { 3, 4, 3, 1220 },
			["Delivers|spineshatter"] = { 1, 5, -20, 1228 },
			["Druidcoachx|spineshatter"] = { 1, 5, -20, 1232 },
			["Fedowjr|spineshatter"] = { 3, 3, -22, 1184 },
			["Saptain|spineshatter"] = { 3, 3, -19, 1020 },
			["Enhbeastx|spineshatter"] = { 2, 3, -6, 1026 },
			["Krombopulos|spineshatter"] = { 3, 2, 1, 1277 },
			["Notagainqt|spineshatter"] = { 4, 1, 24, 928 },
			["Premier|spineshatter"] = { 2, 3, -18, 1026 },
			["Qusy|spineshatter"] = { 3, 2, 22, 1276 },
			["Hxtr|spineshatter"] = { 1, 3, -34, 825 },
			["Wraîth|spineshatter"] = { 1, 3, -28, 825 },
			["Enlightmee|spineshatter"] = { 3, 0, 5, 1208 },
			["Bagladybetty|spineshatter"] = { 2, 0, 10, 1099 },
			["Doko|spineshatter"] = { 2, 0, 26, 1340 },
			["Scratm|spineshatter"] = { 1, 1, -14, 1417 },
			["Walida|spineshatter"] = { 2, 0, 26, 1283 },
		},
		[3] = {
			["Shámanká|spineshatter"] = { 19, 11, 52, 1040 },
			["Deadhost|spineshatter"] = { 17, 6, 70, 1037 },
			["Ispøved|spineshatter"] = { 17, 6, 19, 1027 },
			["Jawata|spineshatter"] = { 17, 6, 81, 1045 },
			["Shrektful|spineshatter"] = { 17, 6, 118, 1050 },
			["Gøxysham|spineshatter"] = { 1, 13, -266, 1204 },
			["Gøzzie|spineshatter"] = { 3, 9, -185, 1246 },
			["Duradel|spineshatter"] = { 6, 5, -31, 1184 },
			["Judetski|spineshatter"] = { 6, 5, -46, 1184 },
			["Klarnalock|spineshatter"] = { 6, 5, 0, 1184 },
			["Korleonex|spineshatter"] = { 2, 9, -176, 1230 },
			["Pallmallpasi|spineshatter"] = { 6, 5, -31, 1184 },
			["Vanderx|spineshatter"] = { 6, 5, -42, 1193 },
			["Crabzxtrapzx|spineshatter"] = { 7, 3, -54, 1206 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 1325 },
			["Ffardilo|spineshatter"] = { 6, 4, -22, 1183 },
			["Gøxys|spineshatter"] = { 4, 6, -133, 1272 },
			["Instantv|spineshatter"] = { 8, 2, 28, 1122 },
			["Jkrzz|spineshatter"] = { 8, 2, 60, 1184 },
			["Kolorwl|spineshatter"] = { 4, 6, -131, 1184 },
			["Korleone|spineshatter"] = { 3, 7, -147, 1204 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 1291 },
			["Lôlgroundit|spineshatter"] = { 6, 4, 43, 1176 },
			["Qpidqx|spineshatter"] = { 7, 3, 12, 1184 },
			["Ratherlie|spineshatter"] = { 6, 4, -78, 1183 },
			["Shoganai|spineshatter"] = { 6, 4, -78, 1183 },
			["Brucilla|spineshatter"] = { 4, 4, 52, 825 },
			["Iceclimber|spineshatter"] = { 4, 0, 17, 1004 },
			["Kvs|spineshatter"] = { 4, 0, 17, 1004 },
			["Madti|spineshatter"] = { 4, 0, 17, 1004 },
			["Nickezy|spineshatter"] = { 4, 0, 17, 1004 },
			["Risa|spineshatter"] = { 4, 0, 17, 1004 },
			["Faladrix|spineshatter"] = { 1, 2, -25, 1004 },
		},
	},
}

