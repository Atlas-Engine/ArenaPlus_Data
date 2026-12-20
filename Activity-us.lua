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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1797742784,
	builtText = "2026-12-19 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 3, 2, -18, 59 },
			["Buckup|pagle"] = { 0, 1, -3, 48 },
			["Cconsequence|raden"] = { 0, 1, -3, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 2, 7, 0, 106 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 106 },
			["Statticw|arugal-au"] = { 6, 3, 21, 122 },
			["Romanticide|raden"] = { 8, 0, 407, 82 },
			["Huntardspec|raden"] = { 1, 6, -26, 167 },
			["Nebupeach|nazgrim"] = { 2, 5, -17, 106 },
			["Slumpfoo|raden"] = { 2, 5, 8, 106 },
			["Nattypriest|pagle"] = { 6, 0, 64, 115 },
			["Saintarmor|pagle"] = { 3, 2, -18, 59 },
			["Brètt|raden"] = { 4, 0, 88, 106 },
			["Cconsequence|raden"] = { 0, 3, -18, 46 },
			["Statt|arugal-au"] = { 0, 2, -7, 82 },
			["Stattic|arugal-au"] = { 0, 2, -32, 160 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 106 },
			["Buckup|pagle"] = { 0, 1, -3, 48 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Piratepete|raden"] = { 7, 3, 127, 286 },
			["Fingrplay|raden"] = { 2, 7, 0, 106 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 106 },
			["Nebupeach|nazgrim"] = { 4, 5, -4, 106 },
			["Statticw|arugal-au"] = { 6, 3, 21, 122 },
			["Romanticide|raden"] = { 8, 0, 407, 82 },
			["Huntardspec|raden"] = { 1, 6, -26, 167 },
			["Slumpfoo|raden"] = { 2, 5, 8, 106 },
			["Nattypriest|pagle"] = { 6, 0, 64, 115 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 358 },
			["Saintarmor|pagle"] = { 3, 2, -18, 59 },
			["Brètt|raden"] = { 4, 0, 88, 106 },
			["Deedaniels|raden"] = { 3, 1, 17, 204 },
			["Haileyy|raden"] = { 3, 1, 38, 183 },
			["Cconsequence|raden"] = { 0, 3, -18, 46 },
			["Jackelinc|pagle"] = { 1, 2, 10, 286 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 286 },
			["Statt|arugal-au"] = { 0, 2, -7, 82 },
			["Stattic|arugal-au"] = { 0, 2, -32, 160 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 106 },
			["Buckup|pagle"] = { 0, 1, -3, 48 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 7, 5, 4, 46 },
			["Firegegg|pagle"] = { 2, 9, 29, 371 },
			["Piratepete|raden"] = { 7, 3, 127, 286 },
			["Fingrplay|raden"] = { 2, 7, 0, 106 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 106 },
			["Nebupeach|nazgrim"] = { 4, 5, -4, 106 },
			["Statticw|arugal-au"] = { 6, 3, 21, 122 },
			["Dominis|lei-shen"] = { 7, 1, 60, 536 },
			["Jumpercablez|raden"] = { 7, 1, 56, 514 },
			["Romanticide|raden"] = { 8, 0, 407, 82 },
			["Huntardspec|raden"] = { 1, 6, -26, 167 },
			["Slumpfoo|raden"] = { 2, 5, 8, 106 },
			["Nattypriest|pagle"] = { 6, 0, 64, 115 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 358 },
			["Saintarmor|pagle"] = { 3, 2, -18, 59 },
			["Brètt|raden"] = { 4, 0, 88, 106 },
			["Deedaniels|raden"] = { 3, 1, 17, 204 },
			["Haileyy|raden"] = { 3, 1, 38, 183 },
			["Electabuzz|raden"] = { 2, 1, -2, 562 },
			["Jackelinc|pagle"] = { 1, 2, 10, 286 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 391 },
			["Chotter|pagle"] = { 0, 2, -17, 406 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 286 },
			["Statt|arugal-au"] = { 0, 2, -7, 82 },
			["Stattic|arugal-au"] = { 0, 2, -32, 160 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 106 },
			["Buckup|pagle"] = { 0, 1, -3, 48 },
			["Maddlexie|pagle"] = { 1, 0, 5, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 536 },
			["Ginnette|raden"] = { 12, 15, 25, 1324 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 1288 },
			["Dat|raden"] = { 7, 19, -5, 1199 },
			["Arianagrànde|raden"] = { 12, 12, 168, 1287 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 1282 },
			["Blinnker|pagle"] = { 16, 6, -7, 1385 },
			["Slumpfoo|raden"] = { 10, 12, 5, 106 },
			["Jumpercablez|raden"] = { 12, 9, 75, 514 },
			["Pzychoze|lei-shen"] = { 12, 8, 63, 286 },
			["Cconsequence|raden"] = { 9, 10, -22, 46 },
			["Firegegg|pagle"] = { 2, 17, -8, 371 },
			["Statticw|arugal-au"] = { 9, 9, -32, 122 },
			["Fingrplay|raden"] = { 6, 10, 71, 106 },
			["Atreyuz|galakras"] = { 8, 6, 22, 1366 },
			["Dankenbrew|lei-shen"] = { 8, 6, 22, 1397 },
			["Echodotx|raden"] = { 6, 8, 21, 1297 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1427 },
			["Dohrow|pagle"] = { 6, 6, 31, 1431 },
			["Phöoba|pagle"] = { 6, 6, 13, 1432 },
			["Piratepete|raden"] = { 7, 3, 127, 286 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 106 },
			["Nebupeach|nazgrim"] = { 4, 5, -4, 106 },
			["Deadlifta|pagle"] = { 4, 4, 13, 1416 },
			["Forbes|pagle"] = { 7, 1, 55, 1287 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 1186 },
			["Promiseland|immerseus"] = { 0, 8, -94, 1290 },
			["Romanticide|raden"] = { 8, 0, 407, 82 },
			["Bigdkslams|raden"] = { 5, 2, 12, 1256 },
			["Boofed|raden"] = { 6, 1, -4, 1278 },
			["Huntardspec|raden"] = { 1, 6, -26, 167 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 1186 },
			["Atiko|galakras"] = { 3, 3, -8, 1345 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 1353 },
			["Lvl|raden"] = { 6, 0, 27, 1210 },
			["Nattypriest|pagle"] = { 6, 0, 64, 115 },
			["Onepiecem|pagle"] = { 2, 4, 24, 1186 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 358 },
			["Saintarmor|pagle"] = { 3, 2, -18, 59 },
			["Brètt|raden"] = { 4, 0, 88, 106 },
			["Deedaniels|raden"] = { 3, 1, 17, 204 },
			["Haileyy|raden"] = { 3, 1, 38, 183 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 1388 },
			["Electabuzz|raden"] = { 2, 1, -2, 562 },
			["Euspy|raden"] = { 3, 0, 30, 1186 },
			["Jackelinc|pagle"] = { 1, 2, 10, 286 },
			["Kushgodx|raden"] = { 3, 0, 20, 1221 },
			["Mekimeij|raden"] = { 2, 1, 5, 1353 },
			["Nilio|raden"] = { 2, 1, 26, 1378 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 391 },
			["Riptdy|raden"] = { 3, 0, 28, 1222 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 1186 },
			["Chotter|pagle"] = { 0, 2, -17, 406 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 1366 },
			["Gamßezee|raden"] = { 2, 0, 9, 1263 },
			["Statt|arugal-au"] = { 0, 2, -7, 82 },
			["Stattic|arugal-au"] = { 0, 2, -32, 160 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 106 },
			["Buckup|pagle"] = { 0, 1, -3, 48 },
			["Maddlexie|pagle"] = { 1, 0, 5, 466 },
		},
	},
}

