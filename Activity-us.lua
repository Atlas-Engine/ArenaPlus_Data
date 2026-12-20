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
	built = 1797800390,
	builtText = "2026-12-20 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 145 },
			["Jackelinc|pagle"] = { 0, 2, -4, 151 },
			["Tamerac|raden"] = { 2, 0, 4, 152 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 145 },
			["Jackelinc|pagle"] = { 0, 2, -4, 151 },
			["Tamerac|raden"] = { 2, 0, 4, 152 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Scarykitty|raden"] = { 4, 0, 13, 687 },
			["Headchef|raden"] = { 0, 3, -20, 698 },
			["Nebubanana|raden"] = { 0, 3, -20, 699 },
			["Nebuboom|nazgrim"] = { 0, 3, -3, 706 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 526 },
			["Haileyy|raden"] = { 0, 2, 0, 145 },
			["Jackelinc|pagle"] = { 0, 2, -4, 151 },
			["Møonxz|raden"] = { 2, 0, 26, 526 },
			["Tamerac|raden"] = { 2, 0, 4, 152 },
			["Bouddha|raden"] = { 1, 0, 5, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 945 },
			["Atreyuz|galakras"] = { 11, 9, 13, 802 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 802 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 886 },
			["Slumpfoo|raden"] = { 7, 10, 30, 886 },
			["Champmage|raden"] = { 7, 6, -34, 886 },
			["Xandxr|raden"] = { 7, 6, 148, 886 },
			["Cconsequence|raden"] = { 7, 5, 4, 1006 },
			["Brètt|raden"] = { 7, 4, 148, 886 },
			["Firegegg|pagle"] = { 2, 9, 29, 1331 },
			["Piratepete|raden"] = { 7, 3, 127, 1246 },
			["Aisten|galakras"] = { 5, 4, 5, 761 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 758 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 813 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 1066 },
			["Leddyx|pagle"] = { 3, 6, 4, 813 },
			["Statticw|arugal-au"] = { 6, 3, 21, 1082 },
			["Daddypompum|raden"] = { 7, 1, 101, 886 },
			["Spongeboby|pagle"] = { 7, 1, 35, 886 },
			["Teatable|raden"] = { 8, 0, 25, 748 },
			["Huntardspec|raden"] = { 1, 6, -26, 1127 },
			["Nuzzles|raden"] = { 3, 4, 3, 807 },
			["Sadarade|raden"] = { 3, 4, -6, 807 },
			["Haileyy|raden"] = { 3, 3, 38, 145 },
			["Nattypriest|pagle"] = { 6, 0, 64, 1075 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1318 },
			["Djswaglordz|raden"] = { 3, 2, 68, 908 },
			["Jackelinc|pagle"] = { 1, 4, 6, 151 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 526 },
			["Saintarmor|pagle"] = { 3, 2, -18, 1019 },
			["Deedaniels|raden"] = { 3, 1, 17, 1164 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 706 },
			["Scarykitty|raden"] = { 4, 0, 13, 687 },
			["Headchef|raden"] = { 0, 3, -20, 698 },
			["Lavablob|pagle"] = { 0, 3, -4, 737 },
			["Nebubanana|raden"] = { 0, 3, -20, 699 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1351 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 901 },
			["Bbqwingz|raden"] = { 1, 1, 9, 784 },
			["Chotter|pagle"] = { 0, 2, -17, 1366 },
			["Damacus|raden"] = { 1, 1, 3, 937 },
			["Dohrow|pagle"] = { 1, 1, 2, 889 },
			["Møonxz|raden"] = { 2, 0, 26, 526 },
			["Phöoba|pagle"] = { 1, 1, 0, 891 },
			["Qrux|pagle"] = { 1, 1, 3, 936 },
			["Statt|arugal-au"] = { 0, 2, -7, 1042 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1120 },
			["Tamerac|raden"] = { 2, 0, 4, 152 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 1066 },
			["Bouddha|raden"] = { 1, 0, 5, 526 },
			["Buckup|pagle"] = { 0, 1, -3, 1008 },
			["Dat|raden"] = { 1, 0, 9, 791 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1426 },
		},
	},
}

