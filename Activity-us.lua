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
	built = 1797775191,
	builtText = "2026-12-20 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 106 },
			["Møonxz|raden"] = { 2, 0, 26, 106 },
			["Bouddha|raden"] = { 1, 0, 5, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Teatable|raden"] = { 8, 0, 25, 328 },
			["Aisten|galakras"] = { 4, 3, 1, 341 },
			["Dankenstein|lei-shen"] = { 4, 3, 14, 338 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 286 },
			["Scarykitty|raden"] = { 4, 0, 13, 267 },
			["Headchef|raden"] = { 0, 3, -20, 278 },
			["Lavablob|pagle"] = { 0, 3, -4, 317 },
			["Nebubanana|raden"] = { 0, 3, -20, 279 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 106 },
			["Møonxz|raden"] = { 2, 0, 26, 106 },
			["Bouddha|raden"] = { 1, 0, 5, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 525 },
			["Atreyuz|galakras"] = { 11, 9, 13, 382 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 382 },
			["Nebupeach|nazgrim"] = { 7, 10, -30, 466 },
			["Slumpfoo|raden"] = { 7, 10, 30, 466 },
			["Champmage|raden"] = { 7, 6, -34, 466 },
			["Xandxr|raden"] = { 7, 6, 148, 466 },
			["Brètt|raden"] = { 7, 4, 148, 466 },
			["Aisten|galakras"] = { 5, 4, 5, 341 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 338 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 393 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 646 },
			["Leddyx|pagle"] = { 3, 6, 4, 393 },
			["Statticw|arugal-au"] = { 6, 3, 21, 662 },
			["Daddypompum|raden"] = { 7, 1, 101, 466 },
			["Spongeboby|pagle"] = { 7, 1, 35, 466 },
			["Teatable|raden"] = { 8, 0, 25, 328 },
			["Huntardspec|raden"] = { 1, 6, -26, 707 },
			["Nuzzles|raden"] = { 3, 4, 3, 387 },
			["Sadarade|raden"] = { 3, 4, -6, 387 },
			["Nattypriest|pagle"] = { 6, 0, 64, 655 },
			["Djswaglordz|raden"] = { 3, 2, 68, 488 },
			["Saintarmor|pagle"] = { 3, 2, -18, 599 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 286 },
			["Scarykitty|raden"] = { 4, 0, 13, 267 },
			["Cconsequence|raden"] = { 0, 3, -18, 586 },
			["Headchef|raden"] = { 0, 3, -20, 278 },
			["Lavablob|pagle"] = { 0, 3, -4, 317 },
			["Nebubanana|raden"] = { 0, 3, -20, 279 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 106 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 481 },
			["Bbqwingz|raden"] = { 1, 1, 9, 364 },
			["Damacus|raden"] = { 1, 1, 3, 517 },
			["Dohrow|pagle"] = { 1, 1, 2, 469 },
			["Møonxz|raden"] = { 2, 0, 26, 106 },
			["Phöoba|pagle"] = { 1, 1, 0, 471 },
			["Qrux|pagle"] = { 1, 1, 3, 516 },
			["Statt|arugal-au"] = { 0, 2, -7, 622 },
			["Stattic|arugal-au"] = { 0, 2, -32, 700 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 646 },
			["Bouddha|raden"] = { 1, 0, 5, 106 },
			["Buckup|pagle"] = { 0, 1, -3, 588 },
			["Dat|raden"] = { 1, 0, 9, 371 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 525 },
			["Atreyuz|galakras"] = { 11, 9, 13, 382 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 382 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 466 },
			["Slumpfoo|raden"] = { 7, 10, 30, 466 },
			["Champmage|raden"] = { 7, 6, -34, 466 },
			["Xandxr|raden"] = { 7, 6, 148, 466 },
			["Cconsequence|raden"] = { 7, 5, 4, 586 },
			["Brètt|raden"] = { 7, 4, 148, 466 },
			["Firegegg|pagle"] = { 2, 9, 29, 911 },
			["Piratepete|raden"] = { 7, 3, 127, 826 },
			["Aisten|galakras"] = { 5, 4, 5, 341 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 338 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 393 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 646 },
			["Leddyx|pagle"] = { 3, 6, 4, 393 },
			["Statticw|arugal-au"] = { 6, 3, 21, 662 },
			["Daddypompum|raden"] = { 7, 1, 101, 466 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1076 },
			["Jumpercablez|raden"] = { 7, 1, 56, 1054 },
			["Spongeboby|pagle"] = { 7, 1, 35, 466 },
			["Teatable|raden"] = { 8, 0, 25, 328 },
			["Huntardspec|raden"] = { 1, 6, -26, 707 },
			["Nuzzles|raden"] = { 3, 4, 3, 387 },
			["Sadarade|raden"] = { 3, 4, -6, 387 },
			["Nattypriest|pagle"] = { 6, 0, 64, 655 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 898 },
			["Djswaglordz|raden"] = { 3, 2, 68, 488 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 106 },
			["Saintarmor|pagle"] = { 3, 2, -18, 599 },
			["Deedaniels|raden"] = { 3, 1, 17, 744 },
			["Haileyy|raden"] = { 3, 1, 38, 723 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 286 },
			["Scarykitty|raden"] = { 4, 0, 13, 267 },
			["Electabuzz|raden"] = { 2, 1, -2, 1102 },
			["Headchef|raden"] = { 0, 3, -20, 278 },
			["Jackelinc|pagle"] = { 1, 2, 10, 826 },
			["Lavablob|pagle"] = { 0, 3, -4, 317 },
			["Nebubanana|raden"] = { 0, 3, -20, 279 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 931 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 481 },
			["Bbqwingz|raden"] = { 1, 1, 9, 364 },
			["Chotter|pagle"] = { 0, 2, -17, 946 },
			["Damacus|raden"] = { 1, 1, 3, 517 },
			["Dohrow|pagle"] = { 1, 1, 2, 469 },
			["Møonxz|raden"] = { 2, 0, 26, 106 },
			["Phöoba|pagle"] = { 1, 1, 0, 471 },
			["Qrux|pagle"] = { 1, 1, 3, 516 },
			["Statt|arugal-au"] = { 0, 2, -7, 622 },
			["Stattic|arugal-au"] = { 0, 2, -32, 700 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 646 },
			["Bouddha|raden"] = { 1, 0, 5, 106 },
			["Buckup|pagle"] = { 0, 1, -3, 588 },
			["Dat|raden"] = { 1, 0, 9, 371 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1006 },
		},
	},
}

