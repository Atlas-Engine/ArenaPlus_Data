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
	built = 1796155171,
	builtText = "2026-12-01 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 16, -82, 38 },
			["Doko|spineshatter"] = { 6, 2, 31, 38 },
			["Walida|spineshatter"] = { 6, 2, 31, 38 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 49 },
			["Praysx|spineshatter"] = { 2, 2, -39, 50 },
		},
		[2] = {
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 49 },
			["Praysx|spineshatter"] = { 1, 0, 3, 50 },
		},
		[3] = {
			["Mdmaxlockx|spineshatter"] = { 7, 3, -35, 49 },
			["Praysx|spineshatter"] = { 7, 3, 0, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 15, 16, -64, 38 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 174 },
			["Lorsh|spineshatter"] = { 7, 5, -8, 135 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 174 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 100 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 166 },
			["Doko|spineshatter"] = { 6, 3, 15, 38 },
			["Walida|spineshatter"] = { 6, 3, 15, 38 },
			["Brubru|spineshatter"] = { 6, 2, 52, 166 },
			["Djznx|thunderstrike"] = { 5, 2, 23, 122 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 117 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 49 },
			["Praysx|spineshatter"] = { 2, 2, -39, 50 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 166 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 70 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 49 },
			["Praysx|spineshatter"] = { 1, 0, 3, 50 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 70 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 49 },
			["Praysx|spineshatter"] = { 8, 3, 5, 50 },
			["Scratm|spineshatter"] = { 8, 3, -47, 64 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 15, 16, -64, 38 },
			["Lorsh|spineshatter"] = { 9, 7, -35, 135 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 174 },
			["Brubru|spineshatter"] = { 8, 4, 38, 166 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 174 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 100 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 205 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 122 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 117 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 166 },
			["Doko|spineshatter"] = { 6, 3, 15, 38 },
			["Walida|spineshatter"] = { 6, 3, 15, 38 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 49 },
			["Praysx|spineshatter"] = { 2, 2, -39, 50 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 166 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 70 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 49 },
			["Praysx|spineshatter"] = { 1, 0, 3, 50 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 70 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 49 },
			["Praysx|spineshatter"] = { 8, 3, 5, 50 },
			["Scratm|spineshatter"] = { 8, 3, -47, 64 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 15, 16, -64, 38 },
			["Lorsh|spineshatter"] = { 9, 7, -35, 135 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 174 },
			["Brubru|spineshatter"] = { 8, 4, 38, 166 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 174 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 100 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 205 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 122 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 117 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 166 },
			["Doko|spineshatter"] = { 6, 3, 15, 38 },
			["Walida|spineshatter"] = { 6, 3, 15, 38 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 49 },
			["Praysx|spineshatter"] = { 2, 2, -39, 50 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 166 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 70 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 49 },
			["Praysx|spineshatter"] = { 1, 0, 3, 50 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 70 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 49 },
			["Praysx|spineshatter"] = { 8, 3, 5, 50 },
			["Scratm|spineshatter"] = { 8, 3, -47, 64 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 37, 35, -73, 38 },
			["Shadøwsfall|thunderstrike"] = { 31, 23, 19, 166 },
			["Lorsh|spineshatter"] = { 16, 10, -66, 135 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 1232 },
			["Сократ|anniversary"] = { 13, 10, -6, 1202 },
			["Brubru|spineshatter"] = { 15, 7, 43, 166 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 1306 },
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 1303 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 1222 },
			["Corness|thunderstrike"] = { 11, 7, 21, 1222 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 1219 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1426 },
			["Zên|spineshatter"] = { 9, 7, 42, 1233 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 174 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 1222 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1426 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 1210 },
			["Zanven|spineshatter"] = { 8, 4, 21, 1210 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 174 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 1246 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1379 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 1246 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1381 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 1246 },
			["Amahasala|spineshatter"] = { 5, 5, -29, 100 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 205 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1421 },
			["Djznx|thunderstrike"] = { 8, 2, 32, 122 },
			["Doko|spineshatter"] = { 6, 4, 0, 38 },
			["Maraani|thunderstrike"] = { 8, 2, 26, 117 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 166 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1422 },
			["Votrex|spineshatter"] = { 7, 3, 32, 1355 },
			["Walida|spineshatter"] = { 6, 4, 0, 38 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1426 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1426 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1426 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1426 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 49 },
			["Praysx|spineshatter"] = { 2, 2, -39, 50 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 70 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 49 },
			["Praysx|spineshatter"] = { 1, 0, 3, 50 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 8, 3, -30, 70 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 49 },
			["Praysx|spineshatter"] = { 8, 3, 5, 50 },
			["Scratm|spineshatter"] = { 8, 3, -47, 64 },
		},
	},
}

