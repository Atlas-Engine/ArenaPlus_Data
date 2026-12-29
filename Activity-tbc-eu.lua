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
	built = 1798570757,
	builtText = "2026-12-29 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Praysx|spineshatter"] = { 9, 5, -92, 39 },
			["Bernadotte|thunderstrike"] = { 3, 4, -10, 59 },
			["Aaliyah|spineshatter"] = { 1, 2, -10, 52 },
			["Nutcracky|spineshatter"] = { 1, 2, -6, 53 },
			["Walida|spineshatter"] = { 1, 0, 13, 23 },
		},
		[3] = {
			["Gøxysham|spineshatter"] = { 1, 6, -130, 59 },
			["Korleonex|spineshatter"] = { 2, 5, -107, 51 },
			["Gøzzie|spineshatter"] = { 0, 3, -63, 60 },
			["Lëssmercy|spineshatter"] = { 2, 0, 15, 31 },
			["Shámanká|spineshatter"] = { 2, 0, 12, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Praysx|spineshatter"] = { 11, 6, -109, 39 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 87 },
			["Ilovejade|spineshatter"] = { 7, 4, -13, 104 },
			["Invinciblexx|spineshatter"] = { 7, 4, -13, 104 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 114 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 87 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 52 },
			["Nutcracky|spineshatter"] = { 5, 4, 19, 53 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 59 },
			["Dogwoman|spineshatter"] = { 2, 3, -45, 156 },
			["Fedowjr|spineshatter"] = { 2, 1, -1, 175 },
			["Doko|spineshatter"] = { 2, 0, 26, 80 },
			["Fedow|spineshatter"] = { 0, 2, -36, 104 },
			["Scratm|spineshatter"] = { 1, 1, -14, 157 },
			["Walida|spineshatter"] = { 2, 0, 26, 23 },
			["Monstertilin|thunderstrike"] = { 1, 0, 6, 104 },
		},
		[3] = {
			["Gøxysham|spineshatter"] = { 1, 10, -218, 59 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 65 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 31 },
			["Shámanká|spineshatter"] = { 9, 1, 57, 37 },
			["Korleonex|spineshatter"] = { 2, 6, -129, 51 },
			["Gøzzie|spineshatter"] = { 0, 7, -148, 60 },
			["Korleone|spineshatter"] = { 0, 4, -85, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Praysx|spineshatter"] = { 11, 6, -109, 39 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 87 },
			["Ilovejade|spineshatter"] = { 7, 4, -13, 104 },
			["Invinciblexx|spineshatter"] = { 7, 4, -13, 104 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 114 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 87 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 52 },
			["Nutcracky|spineshatter"] = { 5, 4, 19, 53 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 59 },
			["Dogwoman|spineshatter"] = { 2, 3, -45, 156 },
			["Fedowjr|spineshatter"] = { 2, 1, -1, 175 },
			["Doko|spineshatter"] = { 2, 0, 26, 80 },
			["Fedow|spineshatter"] = { 0, 2, -36, 104 },
			["Scratm|spineshatter"] = { 1, 1, -14, 157 },
			["Walida|spineshatter"] = { 2, 0, 26, 23 },
			["Monstertilin|thunderstrike"] = { 1, 0, 6, 104 },
		},
		[3] = {
			["Gøxysham|spineshatter"] = { 1, 10, -218, 59 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 65 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 31 },
			["Shámanká|spineshatter"] = { 9, 1, 57, 37 },
			["Korleonex|spineshatter"] = { 2, 6, -129, 51 },
			["Gøzzie|spineshatter"] = { 0, 7, -148, 60 },
			["Korleone|spineshatter"] = { 0, 4, -85, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Praysx|spineshatter"] = { 11, 6, -109, 39 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 87 },
			["Ilovejade|spineshatter"] = { 7, 4, -13, 104 },
			["Invinciblexx|spineshatter"] = { 7, 4, -13, 104 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 114 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 87 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 52 },
			["Nutcracky|spineshatter"] = { 5, 4, 19, 53 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 59 },
			["Dogwoman|spineshatter"] = { 2, 3, -45, 156 },
			["Fedowjr|spineshatter"] = { 2, 1, -1, 175 },
			["Doko|spineshatter"] = { 2, 0, 26, 80 },
			["Fedow|spineshatter"] = { 0, 2, -36, 104 },
			["Scratm|spineshatter"] = { 1, 1, -14, 157 },
			["Walida|spineshatter"] = { 2, 0, 26, 23 },
			["Monstertilin|thunderstrike"] = { 1, 0, 6, 104 },
		},
		[3] = {
			["Gøxysham|spineshatter"] = { 1, 10, -218, 59 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 65 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 31 },
			["Shámanká|spineshatter"] = { 9, 1, 57, 37 },
			["Korleonex|spineshatter"] = { 2, 6, -129, 51 },
			["Gøzzie|spineshatter"] = { 0, 7, -148, 60 },
			["Korleone|spineshatter"] = { 0, 4, -85, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 1030 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 1017 },
			["Quzy|spineshatter"] = { 28, 20, -129, 1171 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 1035 },
			["Сократ|anniversary"] = { 23, 19, -18, 1036 },
			["Mblol|spineshatter"] = { 24, 15, -11, 1037 },
			["Zeby|spineshatter"] = { 21, 17, -155, 1067 },
			["Noope|spineshatter"] = { 15, 13, 196, 1068 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 1236 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 1171 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 1246 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 1037 },
			["Nutcracky|spineshatter"] = { 7, 12, -47, 53 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 1364 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1424 },
			["Praysx|spineshatter"] = { 11, 6, -109, 39 },
			["Queterror|spineshatter"] = { 9, 7, 4, 1171 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 1294 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 1364 },
			["Primár|spineshatter"] = { 7, 6, -13, 1294 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 1364 },
			["Temuzizz|spineshatter"] = { 5, 7, 3, 87 },
			["Ilovejade|spineshatter"] = { 7, 4, -13, 104 },
			["Invinciblexx|spineshatter"] = { 7, 4, -13, 104 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 1275 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 1364 },
			["Myrtilles|spineshatter"] = { 6, 4, 6, 114 },
			["Pearon|spineshatter"] = { 6, 4, 19, 1100 },
			["Scratm|spineshatter"] = { 4, 6, -80, 157 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 1184 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 1221 },
			["Tìes|spineshatter"] = { 6, 4, -6, 1211 },
			["Togt|spineshatter"] = { 6, 4, 19, 1099 },
			["Tyksteg|spineshatter"] = { 4, 6, -10, 87 },
			["Weavex|spineshatter"] = { 3, 7, -27, 1389 },
			["Aaliyah|spineshatter"] = { 5, 4, 10, 52 },
			["Matteex|spineshatter"] = { 5, 4, 33, 1238 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1440 },
			["Bernadotte|thunderstrike"] = { 4, 4, -4, 59 },
			["Icehell|spineshatter"] = { 5, 3, -10, 1364 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 1184 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 1184 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 1125 },
			["Chimas|spineshatter"] = { 0, 5, 0, 1203 },
			["Dogwoman|spineshatter"] = { 2, 3, -45, 156 },
			["Fedowjr|spineshatter"] = { 2, 1, -1, 175 },
			["Koeter|spineshatter"] = { 3, 0, 18, 1370 },
			["Tamár|spineshatter"] = { 3, 0, 19, 1370 },
			["Doko|spineshatter"] = { 2, 0, 26, 80 },
			["Fedow|spineshatter"] = { 0, 2, -36, 104 },
			["Lôlgroundit|spineshatter"] = { 1, 1, 0, 1386 },
			["Walida|spineshatter"] = { 2, 0, 26, 23 },
			["Monstertilin|thunderstrike"] = { 1, 0, 6, 104 },
		},
		[3] = {
			["Gøxysham|spineshatter"] = { 1, 10, -218, 59 },
			["Fbiopenop|spineshatter"] = { 9, 1, 66, 65 },
			["Lëssmercy|spineshatter"] = { 9, 1, 68, 31 },
			["Shámanká|spineshatter"] = { 9, 1, 57, 37 },
			["Korleonex|spineshatter"] = { 2, 6, -129, 51 },
			["Gøzzie|spineshatter"] = { 0, 7, -148, 60 },
			["Korleone|spineshatter"] = { 0, 4, -85, 104 },
		},
	},
}

