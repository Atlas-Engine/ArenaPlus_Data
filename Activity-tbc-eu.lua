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
	built = 1796151561,
	builtText = "2026-12-01 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Amahasala|spineshatter"] = { 5, 5, -29, 40 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 57 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 10 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 7, 3, -34, 10 },
			["Scratm|spineshatter"] = { 7, 3, -50, 3 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Agaj|thunderstrike"] = { 7, 5, 8, 114 },
			["Lorsh|spineshatter"] = { 7, 5, -8, 75 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 114 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 40 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 145 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 105 },
			["Brubru|spineshatter"] = { 6, 2, 52, 105 },
			["Djznx|thunderstrike"] = { 5, 2, 23, 62 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 57 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 105 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 105 },
			["Doko|spineshatter"] = { 0, 1, -16, 105 },
			["Walida|spineshatter"] = { 0, 1, -16, 105 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 10 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 10 },
			["Scratm|spineshatter"] = { 8, 3, -47, 3 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 105 },
			["Praysx|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 9, 7, -35, 75 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 114 },
			["Brubru|spineshatter"] = { 8, 4, 38, 105 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 114 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 40 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 145 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 62 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 57 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 105 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 105 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 105 },
			["Doko|spineshatter"] = { 0, 1, -16, 105 },
			["Walida|spineshatter"] = { 0, 1, -16, 105 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 10 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 10 },
			["Scratm|spineshatter"] = { 8, 3, -47, 3 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 105 },
			["Praysx|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 9, 7, -35, 75 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 114 },
			["Brubru|spineshatter"] = { 8, 4, 38, 105 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 114 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 40 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 145 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 62 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 57 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 105 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 105 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 105 },
			["Doko|spineshatter"] = { 0, 1, -16, 105 },
			["Walida|spineshatter"] = { 0, 1, -16, 105 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 10 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 10 },
			["Scratm|spineshatter"] = { 8, 3, -47, 3 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 105 },
			["Praysx|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 31, 23, 19, 105 },
			["Shadøwsfall|thunderstrike"] = { 31, 23, 19, 105 },
			["Lorsh|spineshatter"] = { 16, 10, -66, 75 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 1172 },
			["Сократ|anniversary"] = { 13, 10, -6, 1142 },
			["Brubru|spineshatter"] = { 15, 7, 43, 105 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 1246 },
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 1243 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 1162 },
			["Corness|thunderstrike"] = { 11, 7, 21, 1161 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 1159 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1365 },
			["Zên|spineshatter"] = { 9, 7, 42, 1173 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 114 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 1162 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1431 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1365 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 1150 },
			["Zanven|spineshatter"] = { 8, 4, 21, 1150 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 114 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 1185 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1319 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 1185 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1320 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 1185 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 40 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 145 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1361 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 62 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 57 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 105 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1362 },
			["Votrex|spineshatter"] = { 7, 3, 32, 1295 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1365 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1365 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1365 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1365 },
			["Doko|spineshatter"] = { 0, 2, -31, 105 },
			["Walida|spineshatter"] = { 0, 2, -31, 105 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 10 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 10 },
			["Scratm|spineshatter"] = { 8, 3, -47, 3 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 105 },
			["Praysx|spineshatter"] = { 1, 0, 5, 105 },
		},
	},
}

