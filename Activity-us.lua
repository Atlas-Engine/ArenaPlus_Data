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
	built = 1797807589,
	builtText = "2026-12-20 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 6, 0, 39, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 6, 0, 39, 11 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 6, 0, 39, 11 },
			["Haileyy|raden"] = { 0, 2, 0, 265 },
			["Jackelinc|pagle"] = { 0, 2, -4, 271 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 106 },
			["Tamerac|raden"] = { 2, 0, 4, 272 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 6, 0, 39, 11 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 646 },
			["Haileyy|raden"] = { 0, 2, 0, 265 },
			["Jackelinc|pagle"] = { 0, 2, -4, 271 },
			["Møonxz|raden"] = { 2, 0, 26, 646 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 106 },
			["Tamerac|raden"] = { 2, 0, 4, 272 },
			["Bouddha|raden"] = { 1, 0, 5, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 1065 },
			["Atreyuz|galakras"] = { 11, 9, 13, 922 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 922 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 1006 },
			["Slumpfoo|raden"] = { 7, 10, 30, 1006 },
			["Champmage|raden"] = { 7, 6, -34, 1006 },
			["Xandxr|raden"] = { 7, 6, 148, 1006 },
			["Brètt|raden"] = { 7, 4, 148, 1006 },
			["Deedaniels|raden"] = { 9, 1, 56, 11 },
			["Piratepete|raden"] = { 7, 3, 127, 1366 },
			["Aisten|galakras"] = { 5, 4, 5, 881 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 878 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 933 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 1186 },
			["Leddyx|pagle"] = { 3, 6, 4, 933 },
			["Statticw|arugal-au"] = { 6, 3, 21, 1202 },
			["Daddypompum|raden"] = { 7, 1, 101, 1006 },
			["Spongeboby|pagle"] = { 7, 1, 35, 1006 },
			["Teatable|raden"] = { 8, 0, 25, 868 },
			["Huntardspec|raden"] = { 1, 6, -26, 1247 },
			["Nuzzles|raden"] = { 3, 4, 3, 927 },
			["Sadarade|raden"] = { 3, 4, -6, 927 },
			["Haileyy|raden"] = { 3, 3, 38, 265 },
			["Nattypriest|pagle"] = { 6, 0, 64, 1195 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1438 },
			["Djswaglordz|raden"] = { 3, 2, 68, 1028 },
			["Jackelinc|pagle"] = { 1, 4, 6, 271 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 646 },
			["Saintarmor|pagle"] = { 3, 2, -18, 1139 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 826 },
			["Scarykitty|raden"] = { 4, 0, 13, 807 },
			["Cconsequence|raden"] = { 0, 3, -18, 1126 },
			["Headchef|raden"] = { 0, 3, -20, 818 },
			["Lavablob|pagle"] = { 0, 3, -4, 857 },
			["Nebubanana|raden"] = { 0, 3, -20, 819 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 1021 },
			["Bbqwingz|raden"] = { 1, 1, 9, 904 },
			["Damacus|raden"] = { 1, 1, 3, 1057 },
			["Dohrow|pagle"] = { 1, 1, 2, 1009 },
			["Møonxz|raden"] = { 2, 0, 26, 646 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 106 },
			["Phöoba|pagle"] = { 1, 1, 0, 1011 },
			["Qrux|pagle"] = { 1, 1, 3, 1056 },
			["Statt|arugal-au"] = { 0, 2, -7, 1162 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1240 },
			["Tamerac|raden"] = { 2, 0, 4, 272 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 1186 },
			["Bouddha|raden"] = { 1, 0, 5, 646 },
			["Buckup|pagle"] = { 0, 1, -3, 1128 },
			["Dat|raden"] = { 1, 0, 9, 911 },
		},
	},
}

