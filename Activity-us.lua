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
	built = 1797778787,
	builtText = "2026-12-20 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 166 },
			["Møonxz|raden"] = { 2, 0, 26, 166 },
			["Bouddha|raden"] = { 1, 0, 5, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Scarykitty|raden"] = { 4, 0, 13, 327 },
			["Headchef|raden"] = { 0, 3, -20, 338 },
			["Nebubanana|raden"] = { 0, 3, -20, 339 },
			["Nebuboom|nazgrim"] = { 0, 3, -3, 346 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 166 },
			["Møonxz|raden"] = { 2, 0, 26, 166 },
			["Bouddha|raden"] = { 1, 0, 5, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 585 },
			["Atreyuz|galakras"] = { 11, 9, 13, 442 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 442 },
			["Nebupeach|nazgrim"] = { 7, 10, -30, 526 },
			["Slumpfoo|raden"] = { 7, 10, 30, 526 },
			["Champmage|raden"] = { 7, 6, -34, 526 },
			["Xandxr|raden"] = { 7, 6, 148, 526 },
			["Brètt|raden"] = { 7, 4, 148, 526 },
			["Aisten|galakras"] = { 5, 4, 5, 401 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 398 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 453 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 706 },
			["Leddyx|pagle"] = { 3, 6, 4, 453 },
			["Daddypompum|raden"] = { 7, 1, 101, 526 },
			["Spongeboby|pagle"] = { 7, 1, 35, 526 },
			["Teatable|raden"] = { 8, 0, 25, 388 },
			["Nuzzles|raden"] = { 3, 4, 3, 447 },
			["Sadarade|raden"] = { 3, 4, -6, 447 },
			["Nattypriest|pagle"] = { 6, 0, 64, 715 },
			["Djswaglordz|raden"] = { 3, 2, 68, 548 },
			["Saintarmor|pagle"] = { 3, 2, -18, 659 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 346 },
			["Scarykitty|raden"] = { 4, 0, 13, 327 },
			["Headchef|raden"] = { 0, 3, -20, 338 },
			["Lavablob|pagle"] = { 0, 3, -4, 377 },
			["Nebubanana|raden"] = { 0, 3, -20, 339 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 166 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 541 },
			["Bbqwingz|raden"] = { 1, 1, 9, 424 },
			["Damacus|raden"] = { 1, 1, 3, 577 },
			["Dohrow|pagle"] = { 1, 1, 2, 529 },
			["Møonxz|raden"] = { 2, 0, 26, 166 },
			["Phöoba|pagle"] = { 1, 1, 0, 531 },
			["Qrux|pagle"] = { 1, 1, 3, 576 },
			["Statt|arugal-au"] = { 0, 2, -7, 682 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 706 },
			["Bouddha|raden"] = { 1, 0, 5, 166 },
			["Buckup|pagle"] = { 0, 1, -3, 648 },
			["Cconsequence|raden"] = { 0, 1, -3, 646 },
			["Dat|raden"] = { 1, 0, 9, 431 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 585 },
			["Atreyuz|galakras"] = { 11, 9, 13, 442 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 442 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 526 },
			["Slumpfoo|raden"] = { 7, 10, 30, 526 },
			["Champmage|raden"] = { 7, 6, -34, 526 },
			["Xandxr|raden"] = { 7, 6, 148, 526 },
			["Cconsequence|raden"] = { 7, 5, 4, 646 },
			["Brètt|raden"] = { 7, 4, 148, 526 },
			["Firegegg|pagle"] = { 2, 9, 29, 971 },
			["Piratepete|raden"] = { 7, 3, 127, 886 },
			["Aisten|galakras"] = { 5, 4, 5, 401 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 398 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 453 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 706 },
			["Leddyx|pagle"] = { 3, 6, 4, 453 },
			["Statticw|arugal-au"] = { 6, 3, 21, 722 },
			["Daddypompum|raden"] = { 7, 1, 101, 526 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1136 },
			["Jumpercablez|raden"] = { 7, 1, 56, 1114 },
			["Spongeboby|pagle"] = { 7, 1, 35, 526 },
			["Teatable|raden"] = { 8, 0, 25, 388 },
			["Huntardspec|raden"] = { 1, 6, -26, 767 },
			["Nuzzles|raden"] = { 3, 4, 3, 447 },
			["Sadarade|raden"] = { 3, 4, -6, 447 },
			["Nattypriest|pagle"] = { 6, 0, 64, 715 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 958 },
			["Djswaglordz|raden"] = { 3, 2, 68, 548 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 166 },
			["Saintarmor|pagle"] = { 3, 2, -18, 659 },
			["Deedaniels|raden"] = { 3, 1, 17, 804 },
			["Haileyy|raden"] = { 3, 1, 38, 783 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 346 },
			["Scarykitty|raden"] = { 4, 0, 13, 327 },
			["Electabuzz|raden"] = { 2, 1, -2, 1162 },
			["Headchef|raden"] = { 0, 3, -20, 338 },
			["Jackelinc|pagle"] = { 1, 2, 10, 886 },
			["Lavablob|pagle"] = { 0, 3, -4, 377 },
			["Nebubanana|raden"] = { 0, 3, -20, 339 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 991 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 541 },
			["Bbqwingz|raden"] = { 1, 1, 9, 424 },
			["Chotter|pagle"] = { 0, 2, -17, 1006 },
			["Damacus|raden"] = { 1, 1, 3, 577 },
			["Dohrow|pagle"] = { 1, 1, 2, 529 },
			["Møonxz|raden"] = { 2, 0, 26, 166 },
			["Phöoba|pagle"] = { 1, 1, 0, 531 },
			["Qrux|pagle"] = { 1, 1, 3, 576 },
			["Statt|arugal-au"] = { 0, 2, -7, 682 },
			["Stattic|arugal-au"] = { 0, 2, -32, 760 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 706 },
			["Bouddha|raden"] = { 1, 0, 5, 166 },
			["Buckup|pagle"] = { 0, 1, -3, 648 },
			["Dat|raden"] = { 1, 0, 9, 431 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1066 },
		},
	},
}

