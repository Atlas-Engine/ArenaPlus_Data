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
	built = 1796147959,
	builtText = "2026-12-01 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Agaj|thunderstrike"] = { 7, 5, 8, 54 },
			["Lorsh|spineshatter"] = { 7, 5, -8, 15 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 54 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 45 },
			["Brubru|spineshatter"] = { 6, 2, 52, 45 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 45 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 45 },
			["Doko|spineshatter"] = { 0, 1, -16, 45 },
			["Walida|spineshatter"] = { 0, 1, -16, 45 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 45 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 45 },
			["Praysx|spineshatter"] = { 1, 0, 5, 45 },
			["Scratm|spineshatter"] = { 1, 0, 3, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 9, 7, -35, 15 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 54 },
			["Brubru|spineshatter"] = { 8, 4, 38, 45 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 54 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 85 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 45 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 45 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 45 },
			["Doko|spineshatter"] = { 0, 1, -16, 45 },
			["Walida|spineshatter"] = { 0, 1, -16, 45 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 45 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 45 },
			["Praysx|spineshatter"] = { 1, 0, 5, 45 },
			["Scratm|spineshatter"] = { 1, 0, 3, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 9, 7, -35, 15 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 54 },
			["Brubru|spineshatter"] = { 8, 4, 38, 45 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 54 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 85 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 45 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 225 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 225 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 45 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 45 },
			["Doko|spineshatter"] = { 0, 1, -16, 45 },
			["Walida|spineshatter"] = { 0, 1, -16, 45 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 45 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 45 },
			["Praysx|spineshatter"] = { 1, 0, 5, 45 },
			["Scratm|spineshatter"] = { 1, 0, 3, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 9, 7, -35, 15 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 54 },
			["Brubru|spineshatter"] = { 8, 4, 38, 45 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 54 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 85 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 45 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 225 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 225 },
			["Ellilol|thunderstrike"] = { 2, 0, 18, 45 },
			["Shadøwsfall|thunderstrike"] = { 2, 0, 18, 45 },
			["Doko|spineshatter"] = { 0, 1, -16, 45 },
			["Walida|spineshatter"] = { 0, 1, -16, 45 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 45 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 45 },
			["Praysx|spineshatter"] = { 1, 0, 5, 45 },
			["Scratm|spineshatter"] = { 1, 0, 3, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 31, 23, 19, 45 },
			["Shadøwsfall|thunderstrike"] = { 31, 23, 19, 45 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 1183 },
			["Lorsh|spineshatter"] = { 16, 10, -66, 15 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 1112 },
			["Сократ|anniversary"] = { 13, 10, -6, 1082 },
			["Brubru|spineshatter"] = { 15, 7, 43, 45 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 1186 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 1102 },
			["Corness|thunderstrike"] = { 11, 7, 21, 1101 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 1099 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1305 },
			["Zên|spineshatter"] = { 9, 7, 42, 1113 },
			["Agaj|thunderstrike"] = { 7, 5, 8, 54 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 1102 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1371 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1305 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 1090 },
			["Zanven|spineshatter"] = { 8, 4, 21, 1090 },
			["Zapahsexa|thunderstrike"] = { 7, 5, 8, 54 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 1125 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1259 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 1125 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1260 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 1125 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 85 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1301 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1302 },
			["Votrex|spineshatter"] = { 7, 3, 32, 1235 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1305 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1305 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1305 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1305 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 1417 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 225 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 225 },
			["Doko|spineshatter"] = { 0, 2, -31, 45 },
			["Walida|spineshatter"] = { 0, 2, -31, 45 },
		},
		[3] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 45 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 4, 45 },
			["Praysx|spineshatter"] = { 1, 0, 5, 45 },
			["Scratm|spineshatter"] = { 1, 0, 3, 45 },
		},
	},
}

