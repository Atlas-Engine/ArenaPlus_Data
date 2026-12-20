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
	built = 1797789589,
	builtText = "2026-12-20 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 346 },
			["Møonxz|raden"] = { 2, 0, 26, 346 },
			["Bouddha|raden"] = { 1, 0, 5, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 11, 9, 13, 622 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 622 },
			["Champmage|raden"] = { 7, 6, -34, 706 },
			["Xandxr|raden"] = { 7, 6, 148, 706 },
			["Nebupeach|nazgrim"] = { 5, 5, -13, 706 },
			["Slumpfoo|raden"] = { 5, 5, 22, 706 },
			["Aisten|galakras"] = { 5, 4, 5, 581 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 578 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 633 },
			["Leddyx|pagle"] = { 3, 6, 4, 633 },
			["Daddypompum|raden"] = { 7, 1, 101, 706 },
			["Spongeboby|pagle"] = { 7, 1, 35, 706 },
			["Teatable|raden"] = { 8, 0, 25, 568 },
			["Brètt|raden"] = { 3, 4, 60, 706 },
			["Nuzzles|raden"] = { 3, 4, 3, 627 },
			["Sadarade|raden"] = { 3, 4, -6, 627 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 526 },
			["Scarykitty|raden"] = { 4, 0, 13, 507 },
			["Headchef|raden"] = { 0, 3, -20, 518 },
			["Lavablob|pagle"] = { 0, 3, -4, 557 },
			["Nebubanana|raden"] = { 0, 3, -20, 519 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 346 },
			["Bbqwingz|raden"] = { 1, 1, 9, 604 },
			["Dohrow|pagle"] = { 1, 1, 2, 709 },
			["Møonxz|raden"] = { 2, 0, 26, 346 },
			["Phöoba|pagle"] = { 1, 1, 0, 711 },
			["Bouddha|raden"] = { 1, 0, 5, 346 },
			["Dat|raden"] = { 1, 0, 9, 611 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 765 },
			["Atreyuz|galakras"] = { 11, 9, 13, 622 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 622 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 706 },
			["Slumpfoo|raden"] = { 7, 10, 30, 706 },
			["Champmage|raden"] = { 7, 6, -34, 706 },
			["Xandxr|raden"] = { 7, 6, 148, 706 },
			["Cconsequence|raden"] = { 7, 5, 4, 826 },
			["Brètt|raden"] = { 7, 4, 148, 706 },
			["Firegegg|pagle"] = { 2, 9, 29, 1151 },
			["Piratepete|raden"] = { 7, 3, 127, 1066 },
			["Aisten|galakras"] = { 5, 4, 5, 581 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 578 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 633 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 886 },
			["Leddyx|pagle"] = { 3, 6, 4, 633 },
			["Statticw|arugal-au"] = { 6, 3, 21, 902 },
			["Daddypompum|raden"] = { 7, 1, 101, 706 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1316 },
			["Jumpercablez|raden"] = { 7, 1, 56, 1294 },
			["Spongeboby|pagle"] = { 7, 1, 35, 706 },
			["Teatable|raden"] = { 8, 0, 25, 568 },
			["Huntardspec|raden"] = { 1, 6, -26, 947 },
			["Nuzzles|raden"] = { 3, 4, 3, 627 },
			["Sadarade|raden"] = { 3, 4, -6, 627 },
			["Nattypriest|pagle"] = { 6, 0, 64, 895 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1138 },
			["Djswaglordz|raden"] = { 3, 2, 68, 728 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 346 },
			["Saintarmor|pagle"] = { 3, 2, -18, 839 },
			["Deedaniels|raden"] = { 3, 1, 17, 984 },
			["Haileyy|raden"] = { 3, 1, 38, 963 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 526 },
			["Scarykitty|raden"] = { 4, 0, 13, 507 },
			["Electabuzz|raden"] = { 2, 1, -2, 1342 },
			["Headchef|raden"] = { 0, 3, -20, 518 },
			["Jackelinc|pagle"] = { 1, 2, 10, 1066 },
			["Lavablob|pagle"] = { 0, 3, -4, 557 },
			["Nebubanana|raden"] = { 0, 3, -20, 519 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1171 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 721 },
			["Bbqwingz|raden"] = { 1, 1, 9, 604 },
			["Chotter|pagle"] = { 0, 2, -17, 1186 },
			["Damacus|raden"] = { 1, 1, 3, 757 },
			["Dohrow|pagle"] = { 1, 1, 2, 709 },
			["Møonxz|raden"] = { 2, 0, 26, 346 },
			["Phöoba|pagle"] = { 1, 1, 0, 711 },
			["Qrux|pagle"] = { 1, 1, 3, 756 },
			["Statt|arugal-au"] = { 0, 2, -7, 862 },
			["Stattic|arugal-au"] = { 0, 2, -32, 940 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 886 },
			["Bouddha|raden"] = { 1, 0, 5, 346 },
			["Buckup|pagle"] = { 0, 1, -3, 828 },
			["Dat|raden"] = { 1, 0, 9, 611 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1246 },
		},
	},
}

