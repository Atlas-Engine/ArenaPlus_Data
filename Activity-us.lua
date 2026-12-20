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
	built = 1797782387,
	builtText = "2026-12-20 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 226 },
			["Møonxz|raden"] = { 2, 0, 26, 226 },
			["Bouddha|raden"] = { 1, 0, 5, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 11, 9, 13, 502 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 502 },
			["Fingrplay|raden"] = { 7, 7, 62, 645 },
			["Champmage|raden"] = { 7, 6, -34, 586 },
			["Xandxr|raden"] = { 7, 6, 148, 586 },
			["Nebupeach|nazgrim"] = { 5, 5, -13, 586 },
			["Slumpfoo|raden"] = { 5, 5, 22, 586 },
			["Aisten|galakras"] = { 5, 4, 5, 461 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 458 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 513 },
			["Leddyx|pagle"] = { 3, 6, 4, 513 },
			["Daddypompum|raden"] = { 7, 1, 101, 586 },
			["Spongeboby|pagle"] = { 7, 1, 35, 586 },
			["Teatable|raden"] = { 8, 0, 25, 448 },
			["Brètt|raden"] = { 3, 4, 60, 586 },
			["Nuzzles|raden"] = { 3, 4, 3, 507 },
			["Sadarade|raden"] = { 3, 4, -6, 507 },
			["Djswaglordz|raden"] = { 3, 2, 68, 608 },
			["Saintarmor|pagle"] = { 3, 2, -18, 719 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 406 },
			["Scarykitty|raden"] = { 4, 0, 13, 387 },
			["Headchef|raden"] = { 0, 3, -20, 398 },
			["Lavablob|pagle"] = { 0, 3, -4, 437 },
			["Nebubanana|raden"] = { 0, 3, -20, 399 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 226 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 601 },
			["Bbqwingz|raden"] = { 1, 1, 9, 484 },
			["Damacus|raden"] = { 1, 1, 3, 637 },
			["Dohrow|pagle"] = { 1, 1, 2, 589 },
			["Møonxz|raden"] = { 2, 0, 26, 226 },
			["Phöoba|pagle"] = { 1, 1, 0, 591 },
			["Qrux|pagle"] = { 1, 1, 3, 636 },
			["Bouddha|raden"] = { 1, 0, 5, 226 },
			["Buckup|pagle"] = { 0, 1, -3, 708 },
			["Cconsequence|raden"] = { 0, 1, -3, 706 },
			["Dat|raden"] = { 1, 0, 9, 491 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 645 },
			["Atreyuz|galakras"] = { 11, 9, 13, 502 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 502 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 586 },
			["Slumpfoo|raden"] = { 7, 10, 30, 586 },
			["Champmage|raden"] = { 7, 6, -34, 586 },
			["Xandxr|raden"] = { 7, 6, 148, 586 },
			["Cconsequence|raden"] = { 7, 5, 4, 706 },
			["Brètt|raden"] = { 7, 4, 148, 586 },
			["Firegegg|pagle"] = { 2, 9, 29, 1031 },
			["Piratepete|raden"] = { 7, 3, 127, 946 },
			["Aisten|galakras"] = { 5, 4, 5, 461 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 458 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 513 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 766 },
			["Leddyx|pagle"] = { 3, 6, 4, 513 },
			["Statticw|arugal-au"] = { 6, 3, 21, 782 },
			["Daddypompum|raden"] = { 7, 1, 101, 586 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1196 },
			["Jumpercablez|raden"] = { 7, 1, 56, 1174 },
			["Spongeboby|pagle"] = { 7, 1, 35, 586 },
			["Teatable|raden"] = { 8, 0, 25, 448 },
			["Huntardspec|raden"] = { 1, 6, -26, 827 },
			["Nuzzles|raden"] = { 3, 4, 3, 507 },
			["Sadarade|raden"] = { 3, 4, -6, 507 },
			["Nattypriest|pagle"] = { 6, 0, 64, 775 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1018 },
			["Djswaglordz|raden"] = { 3, 2, 68, 608 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 226 },
			["Saintarmor|pagle"] = { 3, 2, -18, 719 },
			["Deedaniels|raden"] = { 3, 1, 17, 864 },
			["Haileyy|raden"] = { 3, 1, 38, 843 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 406 },
			["Scarykitty|raden"] = { 4, 0, 13, 387 },
			["Electabuzz|raden"] = { 2, 1, -2, 1222 },
			["Headchef|raden"] = { 0, 3, -20, 398 },
			["Jackelinc|pagle"] = { 1, 2, 10, 946 },
			["Lavablob|pagle"] = { 0, 3, -4, 437 },
			["Nebubanana|raden"] = { 0, 3, -20, 399 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1051 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 601 },
			["Bbqwingz|raden"] = { 1, 1, 9, 484 },
			["Chotter|pagle"] = { 0, 2, -17, 1066 },
			["Damacus|raden"] = { 1, 1, 3, 637 },
			["Dohrow|pagle"] = { 1, 1, 2, 589 },
			["Møonxz|raden"] = { 2, 0, 26, 226 },
			["Phöoba|pagle"] = { 1, 1, 0, 591 },
			["Qrux|pagle"] = { 1, 1, 3, 636 },
			["Statt|arugal-au"] = { 0, 2, -7, 742 },
			["Stattic|arugal-au"] = { 0, 2, -32, 820 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 766 },
			["Bouddha|raden"] = { 1, 0, 5, 226 },
			["Buckup|pagle"] = { 0, 1, -3, 708 },
			["Dat|raden"] = { 1, 0, 9, 491 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1126 },
		},
	},
}

