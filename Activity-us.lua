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
	built = 1797803987,
	builtText = "2026-12-20 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nurfthemonk|raden"] = { 2, 0, 8, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nurfthemonk|raden"] = { 2, 0, 8, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 205 },
			["Jackelinc|pagle"] = { 0, 2, -4, 211 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 46 },
			["Tamerac|raden"] = { 2, 0, 4, 212 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 3, 0, 37, 586 },
			["Haileyy|raden"] = { 0, 2, 0, 205 },
			["Jackelinc|pagle"] = { 0, 2, -4, 211 },
			["Møonxz|raden"] = { 2, 0, 26, 586 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 46 },
			["Tamerac|raden"] = { 2, 0, 4, 212 },
			["Bouddha|raden"] = { 1, 0, 5, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 1005 },
			["Atreyuz|galakras"] = { 11, 9, 13, 862 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 862 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 946 },
			["Slumpfoo|raden"] = { 7, 10, 30, 946 },
			["Champmage|raden"] = { 7, 6, -34, 946 },
			["Xandxr|raden"] = { 7, 6, 148, 946 },
			["Brètt|raden"] = { 7, 4, 148, 946 },
			["Cconsequence|raden"] = { 6, 5, -5, 1066 },
			["Firegegg|pagle"] = { 2, 8, 32, 1391 },
			["Piratepete|raden"] = { 7, 3, 127, 1306 },
			["Aisten|galakras"] = { 5, 4, 5, 821 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 818 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 873 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 1126 },
			["Leddyx|pagle"] = { 3, 6, 4, 873 },
			["Statticw|arugal-au"] = { 6, 3, 21, 1142 },
			["Daddypompum|raden"] = { 7, 1, 101, 946 },
			["Spongeboby|pagle"] = { 7, 1, 35, 946 },
			["Teatable|raden"] = { 8, 0, 25, 808 },
			["Huntardspec|raden"] = { 1, 6, -26, 1187 },
			["Nuzzles|raden"] = { 3, 4, 3, 867 },
			["Sadarade|raden"] = { 3, 4, -6, 867 },
			["Haileyy|raden"] = { 3, 3, 38, 205 },
			["Nattypriest|pagle"] = { 6, 0, 64, 1135 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1378 },
			["Djswaglordz|raden"] = { 3, 2, 68, 968 },
			["Jackelinc|pagle"] = { 1, 4, 6, 211 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 586 },
			["Saintarmor|pagle"] = { 3, 2, -18, 1079 },
			["Deedaniels|raden"] = { 3, 1, 17, 1224 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 766 },
			["Scarykitty|raden"] = { 4, 0, 13, 747 },
			["Headchef|raden"] = { 0, 3, -20, 758 },
			["Lavablob|pagle"] = { 0, 3, -4, 797 },
			["Nebubanana|raden"] = { 0, 3, -20, 759 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1411 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 961 },
			["Bbqwingz|raden"] = { 1, 1, 9, 844 },
			["Chotter|pagle"] = { 0, 2, -17, 1426 },
			["Damacus|raden"] = { 1, 1, 3, 997 },
			["Dohrow|pagle"] = { 1, 1, 2, 949 },
			["Møonxz|raden"] = { 2, 0, 26, 586 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 46 },
			["Phöoba|pagle"] = { 1, 1, 0, 951 },
			["Qrux|pagle"] = { 1, 1, 3, 996 },
			["Statt|arugal-au"] = { 0, 2, -7, 1102 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1180 },
			["Tamerac|raden"] = { 2, 0, 4, 212 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 1126 },
			["Bouddha|raden"] = { 1, 0, 5, 586 },
			["Buckup|pagle"] = { 0, 1, -3, 1068 },
			["Dat|raden"] = { 1, 0, 9, 851 },
		},
	},
}

