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
	built = 1797785988,
	builtText = "2026-12-20 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 286 },
			["Møonxz|raden"] = { 2, 0, 26, 286 },
			["Bouddha|raden"] = { 1, 0, 5, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 11, 9, 13, 562 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 562 },
			["Fingrplay|raden"] = { 7, 7, 62, 705 },
			["Champmage|raden"] = { 7, 6, -34, 646 },
			["Xandxr|raden"] = { 7, 6, 148, 646 },
			["Nebupeach|nazgrim"] = { 5, 5, -13, 646 },
			["Slumpfoo|raden"] = { 5, 5, 22, 646 },
			["Aisten|galakras"] = { 5, 4, 5, 521 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 518 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 573 },
			["Leddyx|pagle"] = { 3, 6, 4, 573 },
			["Daddypompum|raden"] = { 7, 1, 101, 646 },
			["Spongeboby|pagle"] = { 7, 1, 35, 646 },
			["Teatable|raden"] = { 8, 0, 25, 508 },
			["Brètt|raden"] = { 3, 4, 60, 646 },
			["Nuzzles|raden"] = { 3, 4, 3, 567 },
			["Sadarade|raden"] = { 3, 4, -6, 567 },
			["Djswaglordz|raden"] = { 3, 2, 68, 668 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 466 },
			["Scarykitty|raden"] = { 4, 0, 13, 447 },
			["Headchef|raden"] = { 0, 3, -20, 458 },
			["Lavablob|pagle"] = { 0, 3, -4, 497 },
			["Nebubanana|raden"] = { 0, 3, -20, 459 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 286 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 661 },
			["Bbqwingz|raden"] = { 1, 1, 9, 544 },
			["Damacus|raden"] = { 1, 1, 3, 697 },
			["Dohrow|pagle"] = { 1, 1, 2, 649 },
			["Møonxz|raden"] = { 2, 0, 26, 286 },
			["Phöoba|pagle"] = { 1, 1, 0, 651 },
			["Qrux|pagle"] = { 1, 1, 3, 696 },
			["Bouddha|raden"] = { 1, 0, 5, 286 },
			["Dat|raden"] = { 1, 0, 9, 551 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 705 },
			["Atreyuz|galakras"] = { 11, 9, 13, 562 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 562 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 646 },
			["Slumpfoo|raden"] = { 7, 10, 30, 646 },
			["Champmage|raden"] = { 7, 6, -34, 646 },
			["Xandxr|raden"] = { 7, 6, 148, 646 },
			["Cconsequence|raden"] = { 7, 5, 4, 766 },
			["Brètt|raden"] = { 7, 4, 148, 646 },
			["Firegegg|pagle"] = { 2, 9, 29, 1091 },
			["Piratepete|raden"] = { 7, 3, 127, 1006 },
			["Aisten|galakras"] = { 5, 4, 5, 521 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 518 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 573 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 826 },
			["Leddyx|pagle"] = { 3, 6, 4, 573 },
			["Statticw|arugal-au"] = { 6, 3, 21, 842 },
			["Daddypompum|raden"] = { 7, 1, 101, 646 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1256 },
			["Jumpercablez|raden"] = { 7, 1, 56, 1234 },
			["Spongeboby|pagle"] = { 7, 1, 35, 646 },
			["Teatable|raden"] = { 8, 0, 25, 508 },
			["Huntardspec|raden"] = { 1, 6, -26, 887 },
			["Nuzzles|raden"] = { 3, 4, 3, 567 },
			["Sadarade|raden"] = { 3, 4, -6, 567 },
			["Nattypriest|pagle"] = { 6, 0, 64, 835 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1078 },
			["Djswaglordz|raden"] = { 3, 2, 68, 668 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 286 },
			["Saintarmor|pagle"] = { 3, 2, -18, 779 },
			["Deedaniels|raden"] = { 3, 1, 17, 924 },
			["Haileyy|raden"] = { 3, 1, 38, 903 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 466 },
			["Scarykitty|raden"] = { 4, 0, 13, 447 },
			["Electabuzz|raden"] = { 2, 1, -2, 1282 },
			["Headchef|raden"] = { 0, 3, -20, 458 },
			["Jackelinc|pagle"] = { 1, 2, 10, 1006 },
			["Lavablob|pagle"] = { 0, 3, -4, 497 },
			["Nebubanana|raden"] = { 0, 3, -20, 459 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1111 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 661 },
			["Bbqwingz|raden"] = { 1, 1, 9, 544 },
			["Chotter|pagle"] = { 0, 2, -17, 1126 },
			["Damacus|raden"] = { 1, 1, 3, 697 },
			["Dohrow|pagle"] = { 1, 1, 2, 649 },
			["Møonxz|raden"] = { 2, 0, 26, 286 },
			["Phöoba|pagle"] = { 1, 1, 0, 651 },
			["Qrux|pagle"] = { 1, 1, 3, 696 },
			["Statt|arugal-au"] = { 0, 2, -7, 802 },
			["Stattic|arugal-au"] = { 0, 2, -32, 880 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 826 },
			["Bouddha|raden"] = { 1, 0, 5, 286 },
			["Buckup|pagle"] = { 0, 1, -3, 768 },
			["Dat|raden"] = { 1, 0, 9, 551 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1186 },
		},
	},
}

