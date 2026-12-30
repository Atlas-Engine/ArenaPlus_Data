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
	built = 1798639156,
	builtText = "2026-12-30 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 12, 10, 6, 705 },
			["Guzimir|spineshatter"] = { 8, 9, -1, 705 },
			["Fbiopenop|spineshatter"] = { 9, 7, -18, 705 },
			["Jääkuubik|spineshatter"] = { 9, 7, -18, 705 },
			["Hxtr|spineshatter"] = { 1, 3, -34, 705 },
			["Wraîth|spineshatter"] = { 1, 3, -28, 705 },
		},
		[3] = {
			["Brucilla|spineshatter"] = { 0, 1, -15, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 38, 35, -64, 705 },
			["Guzimir|spineshatter"] = { 34, 34, -24, 705 },
			["Psychapeute|spineshatter"] = { 38, 22, 129, 738 },
			["Zeby|spineshatter"] = { 38, 22, 149, 740 },
			["Crymez|thunderstrike"] = { 29, 27, -56, 808 },
			["Darcula|thunderstrike"] = { 29, 27, -56, 806 },
			["Fbiopenop|spineshatter"] = { 31, 21, 59, 705 },
			["Clivv|spineshatter"] = { 21, 28, -3, 741 },
			["Daisyqt|spineshatter"] = { 21, 28, -3, 740 },
			["Jääkuubik|spineshatter"] = { 28, 17, 74, 705 },
			["Koeter|spineshatter"] = { 24, 19, 19, 852 },
			["Tamár|spineshatter"] = { 24, 19, 30, 853 },
			["Quzy|spineshatter"] = { 17, 23, -19, 902 },
			["Queterror|spineshatter"] = { 14, 18, 33, 934 },
			["Stupidänimal|spineshatter"] = { 14, 18, -83, 999 },
			["Cizionus|spineshatter"] = { 17, 11, -61, 741 },
			["Pattflynnx|spineshatter"] = { 17, 11, 21, 742 },
			["Forksache|spineshatter"] = { 11, 16, -74, 911 },
			["Nennx|spineshatter"] = { 11, 16, -76, 910 },
			["Nimmsi|thunderstrike"] = { 12, 15, -57, 962 },
			["Phukkhislife|thunderstrike"] = { 12, 15, -50, 962 },
			["Nutcracky|spineshatter"] = { 15, 10, 57, 867 },
			["Quernx|spineshatter"] = { 9, 15, -106, 1002 },
			["ßéstcømp|spineshatter"] = { 12, 9, 69, 861 },
			["Fedow|spineshatter"] = { 13, 5, 51, 1102 },
			["Praysx|spineshatter"] = { 11, 6, -109, 1179 },
			["Axays|spineshatter"] = { 10, 6, 14, 818 },
			["Brubru|spineshatter"] = { 9, 7, 86, 800 },
			["Druidcoachxx|spineshatter"] = { 9, 7, 10, 799 },
			["Predatorxd|spineshatter"] = { 13, 3, 48, 1102 },
			["Ilovejade|spineshatter"] = { 11, 4, 15, 1136 },
			["Invinciblexx|spineshatter"] = { 11, 4, 15, 1123 },
			["Baressojr|spineshatter"] = { 10, 4, 58, 867 },
			["Crazybloom|spineshatter"] = { 6, 8, 44, 900 },
			["Onlyswaps|spineshatter"] = { 6, 8, 111, 884 },
			["Venthyr|spineshatter"] = { 10, 4, 66, 865 },
			["Bitemark|spineshatter"] = { 6, 6, 30, 868 },
			["Carrÿ|spineshatter"] = { 6, 6, -40, 867 },
			["Taurenglory|spineshatter"] = { 6, 6, 110, 827 },
			["Temuleo|spineshatter"] = { 7, 5, 19, 884 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 1227 },
			["Zizzap|spineshatter"] = { 7, 5, 41, 983 },
			["Hoochw|spineshatter"] = { 7, 4, 47, 861 },
			["Oînk|spineshatter"] = { 8, 3, 7, 884 },
			["Ddrop|spineshatter"] = { 6, 4, 3, 960 },
			["Derssia|spineshatter"] = { 4, 6, -119, 884 },
			["Mâdàrá|spineshatter"] = { 5, 5, -50, 851 },
			["Muttii|spineshatter"] = { 7, 3, 78, 884 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 1254 },
			["Orcabrina|spineshatter"] = { 5, 5, -16, 922 },
			["Perfecxion|spineshatter"] = { 6, 4, 27, 884 },
			["Sákuråßurst|spineshatter"] = { 6, 4, -4, 817 },
			["Sprö|spineshatter"] = { 5, 5, 16, 926 },
			["Sustanøn|spineshatter"] = { 5, 5, -16, 922 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 1227 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 1192 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 1199 },
			["Chimas|spineshatter"] = { 3, 5, -2, 902 },
			["Dogwoman|spineshatter"] = { 3, 5, -73, 1084 },
			["Monstertilin|thunderstrike"] = { 4, 4, -4, 1064 },
			["Nootnoot|spineshatter"] = { 5, 3, -15, 1064 },
			["Papachi|spineshatter"] = { 3, 5, -58, 1141 },
			["Ragebaitgødx|spineshatter"] = { 5, 3, 20, 884 },
			["Realmoist|spineshatter"] = { 5, 3, 20, 884 },
			["Zizzurp|spineshatter"] = { 3, 5, -25, 1064 },
			["Jäädotx|spineshatter"] = { 3, 4, 3, 1100 },
			["Delivers|spineshatter"] = { 1, 5, -20, 1108 },
			["Druidcoachx|spineshatter"] = { 1, 5, -20, 1112 },
			["Fedowjr|spineshatter"] = { 3, 3, -22, 1064 },
			["Saptain|spineshatter"] = { 3, 3, -19, 900 },
			["Enhbeastx|spineshatter"] = { 2, 3, -6, 906 },
			["Krombopulos|spineshatter"] = { 3, 2, 1, 1157 },
			["Notagainqt|spineshatter"] = { 4, 1, 24, 808 },
			["Premier|spineshatter"] = { 2, 3, -18, 906 },
			["Qusy|spineshatter"] = { 3, 2, 22, 1156 },
			["Hxtr|spineshatter"] = { 1, 3, -34, 705 },
			["Wraîth|spineshatter"] = { 1, 3, -28, 705 },
			["Enlightmee|spineshatter"] = { 3, 0, 5, 1088 },
			["Bagladybetty|spineshatter"] = { 2, 0, 10, 979 },
			["Doko|spineshatter"] = { 2, 0, 26, 1220 },
			["Scratm|spineshatter"] = { 1, 1, -14, 1297 },
			["Walida|spineshatter"] = { 2, 0, 26, 1163 },
		},
		[3] = {
			["Shámanká|spineshatter"] = { 19, 11, 52, 920 },
			["Deadhost|spineshatter"] = { 17, 6, 70, 917 },
			["Ispøved|spineshatter"] = { 17, 6, 19, 907 },
			["Jawata|spineshatter"] = { 17, 6, 81, 925 },
			["Shrektful|spineshatter"] = { 17, 6, 118, 929 },
			["Gøxysham|spineshatter"] = { 1, 13, -266, 1083 },
			["Gøzzie|spineshatter"] = { 3, 9, -185, 1126 },
			["Duradel|spineshatter"] = { 6, 5, -31, 1064 },
			["Judetski|spineshatter"] = { 6, 5, -46, 1064 },
			["Klarnalock|spineshatter"] = { 6, 5, 0, 1064 },
			["Korleonex|spineshatter"] = { 2, 9, -176, 1110 },
			["Pallmallpasi|spineshatter"] = { 6, 5, -31, 1064 },
			["Vanderx|spineshatter"] = { 6, 5, -42, 1073 },
			["Crabzxtrapzx|spineshatter"] = { 7, 3, -54, 1086 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 1205 },
			["Ffardilo|spineshatter"] = { 6, 4, -22, 1063 },
			["Gøxys|spineshatter"] = { 4, 6, -133, 1152 },
			["Instantv|spineshatter"] = { 8, 2, 28, 1002 },
			["Jkrzz|spineshatter"] = { 8, 2, 60, 1064 },
			["Kolorwl|spineshatter"] = { 4, 6, -131, 1064 },
			["Korleone|spineshatter"] = { 3, 7, -147, 1084 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 1171 },
			["Lôlgroundit|spineshatter"] = { 6, 4, 43, 1056 },
			["Qpidqx|spineshatter"] = { 7, 3, 12, 1064 },
			["Ratherlie|spineshatter"] = { 6, 4, -78, 1063 },
			["Shoganai|spineshatter"] = { 6, 4, -78, 1063 },
			["Brucilla|spineshatter"] = { 4, 4, 52, 705 },
			["Iceclimber|spineshatter"] = { 4, 0, 17, 884 },
			["Kvs|spineshatter"] = { 4, 0, 17, 884 },
			["Madti|spineshatter"] = { 4, 0, 17, 884 },
			["Nickezy|spineshatter"] = { 4, 0, 17, 884 },
			["Risa|spineshatter"] = { 4, 0, 17, 884 },
			["Faladrix|spineshatter"] = { 1, 2, -25, 884 },
		},
	},
}

