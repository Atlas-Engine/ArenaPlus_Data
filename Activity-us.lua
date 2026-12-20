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
	built = 1797771589,
	builtText = "2026-12-20 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 46 },
			["Møonxz|raden"] = { 2, 0, 26, 46 },
			["Bouddha|raden"] = { 1, 0, 5, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 46 },
			["Møonxz|raden"] = { 2, 0, 26, 46 },
			["Bouddha|raden"] = { 1, 0, 5, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Aisten|galakras"] = { 5, 4, 5, 281 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 278 },
			["Teatable|raden"] = { 8, 0, 25, 268 },
			["Fíngerplay|galakras"] = { 2, 4, 3, 333 },
			["Leddyx|pagle"] = { 2, 4, 6, 333 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 226 },
			["Scarykitty|raden"] = { 4, 0, 13, 207 },
			["Headchef|raden"] = { 0, 3, -20, 218 },
			["Lavablob|pagle"] = { 0, 3, -4, 257 },
			["Nebubanana|raden"] = { 0, 3, -20, 219 },
			["Nuzzles|raden"] = { 0, 3, -20, 327 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 46 },
			["Sadarade|raden"] = { 0, 3, -23, 327 },
			["Atreyuz|galakras"] = { 2, 0, 6, 322 },
			["Bbqwingz|raden"] = { 1, 1, 9, 304 },
			["Dankenbrew|lei-shen"] = { 2, 0, 6, 322 },
			["Møonxz|raden"] = { 2, 0, 26, 46 },
			["Bouddha|raden"] = { 1, 0, 5, 46 },
			["Dat|raden"] = { 1, 0, 9, 311 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 465 },
			["Atreyuz|galakras"] = { 11, 9, 13, 322 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 322 },
			["Nebupeach|nazgrim"] = { 7, 10, -30, 406 },
			["Slumpfoo|raden"] = { 7, 10, 30, 406 },
			["Champmage|raden"] = { 7, 6, -34, 406 },
			["Xandxr|raden"] = { 7, 6, 148, 406 },
			["Brètt|raden"] = { 7, 4, 148, 406 },
			["Aisten|galakras"] = { 5, 4, 5, 281 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 278 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 333 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 586 },
			["Leddyx|pagle"] = { 3, 6, 4, 333 },
			["Statticw|arugal-au"] = { 6, 3, 21, 602 },
			["Daddypompum|raden"] = { 7, 1, 101, 406 },
			["Spongeboby|pagle"] = { 7, 1, 35, 406 },
			["Teatable|raden"] = { 8, 0, 25, 268 },
			["Huntardspec|raden"] = { 1, 6, -26, 647 },
			["Nuzzles|raden"] = { 3, 4, 3, 327 },
			["Sadarade|raden"] = { 3, 4, -6, 327 },
			["Nattypriest|pagle"] = { 6, 0, 64, 595 },
			["Djswaglordz|raden"] = { 3, 2, 68, 428 },
			["Saintarmor|pagle"] = { 3, 2, -18, 539 },
			["Deedaniels|raden"] = { 3, 1, 17, 684 },
			["Haileyy|raden"] = { 3, 1, 38, 663 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 226 },
			["Scarykitty|raden"] = { 4, 0, 13, 207 },
			["Cconsequence|raden"] = { 0, 3, -18, 526 },
			["Headchef|raden"] = { 0, 3, -20, 218 },
			["Lavablob|pagle"] = { 0, 3, -4, 257 },
			["Nebubanana|raden"] = { 0, 3, -20, 219 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 46 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 421 },
			["Bbqwingz|raden"] = { 1, 1, 9, 304 },
			["Damacus|raden"] = { 1, 1, 3, 457 },
			["Dohrow|pagle"] = { 1, 1, 2, 409 },
			["Møonxz|raden"] = { 2, 0, 26, 46 },
			["Phöoba|pagle"] = { 1, 1, 0, 411 },
			["Qrux|pagle"] = { 1, 1, 3, 456 },
			["Statt|arugal-au"] = { 0, 2, -7, 562 },
			["Stattic|arugal-au"] = { 0, 2, -32, 640 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 586 },
			["Bouddha|raden"] = { 1, 0, 5, 46 },
			["Buckup|pagle"] = { 0, 1, -3, 528 },
			["Dat|raden"] = { 1, 0, 9, 311 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 465 },
			["Atreyuz|galakras"] = { 11, 9, 13, 322 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 322 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 406 },
			["Slumpfoo|raden"] = { 7, 10, 30, 406 },
			["Champmage|raden"] = { 7, 6, -34, 406 },
			["Xandxr|raden"] = { 7, 6, 148, 406 },
			["Cconsequence|raden"] = { 7, 5, 4, 526 },
			["Brètt|raden"] = { 7, 4, 148, 406 },
			["Firegegg|pagle"] = { 2, 9, 29, 851 },
			["Piratepete|raden"] = { 7, 3, 127, 766 },
			["Aisten|galakras"] = { 5, 4, 5, 281 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 278 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 333 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 586 },
			["Leddyx|pagle"] = { 3, 6, 4, 333 },
			["Statticw|arugal-au"] = { 6, 3, 21, 602 },
			["Daddypompum|raden"] = { 7, 1, 101, 406 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1016 },
			["Jumpercablez|raden"] = { 7, 1, 56, 994 },
			["Spongeboby|pagle"] = { 7, 1, 35, 406 },
			["Teatable|raden"] = { 8, 0, 25, 268 },
			["Huntardspec|raden"] = { 1, 6, -26, 647 },
			["Nuzzles|raden"] = { 3, 4, 3, 327 },
			["Sadarade|raden"] = { 3, 4, -6, 327 },
			["Nattypriest|pagle"] = { 6, 0, 64, 595 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 838 },
			["Djswaglordz|raden"] = { 3, 2, 68, 428 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 46 },
			["Saintarmor|pagle"] = { 3, 2, -18, 539 },
			["Deedaniels|raden"] = { 3, 1, 17, 684 },
			["Haileyy|raden"] = { 3, 1, 38, 663 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 226 },
			["Scarykitty|raden"] = { 4, 0, 13, 207 },
			["Electabuzz|raden"] = { 2, 1, -2, 1042 },
			["Headchef|raden"] = { 0, 3, -20, 218 },
			["Jackelinc|pagle"] = { 1, 2, 10, 766 },
			["Lavablob|pagle"] = { 0, 3, -4, 257 },
			["Nebubanana|raden"] = { 0, 3, -20, 219 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 871 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 421 },
			["Bbqwingz|raden"] = { 1, 1, 9, 304 },
			["Chotter|pagle"] = { 0, 2, -17, 886 },
			["Damacus|raden"] = { 1, 1, 3, 457 },
			["Dohrow|pagle"] = { 1, 1, 2, 409 },
			["Møonxz|raden"] = { 2, 0, 26, 46 },
			["Phöoba|pagle"] = { 1, 1, 0, 411 },
			["Qrux|pagle"] = { 1, 1, 3, 456 },
			["Statt|arugal-au"] = { 0, 2, -7, 562 },
			["Stattic|arugal-au"] = { 0, 2, -32, 640 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 586 },
			["Bouddha|raden"] = { 1, 0, 5, 46 },
			["Buckup|pagle"] = { 0, 1, -3, 528 },
			["Dat|raden"] = { 1, 0, 9, 311 },
			["Maddlexie|pagle"] = { 1, 0, 5, 946 },
		},
	},
}

