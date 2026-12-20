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
	built = 1797796789,
	builtText = "2026-12-20 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 85 },
			["Jackelinc|pagle"] = { 0, 2, -4, 91 },
			["Tamerac|raden"] = { 2, 0, 4, 92 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 85 },
			["Jackelinc|pagle"] = { 0, 2, -4, 91 },
			["Tamerac|raden"] = { 2, 0, 4, 92 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Teatable|raden"] = { 8, 0, 25, 688 },
			["Aisten|galakras"] = { 4, 3, 1, 701 },
			["Dankenstein|lei-shen"] = { 4, 3, 14, 698 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 646 },
			["Scarykitty|raden"] = { 4, 0, 13, 627 },
			["Headchef|raden"] = { 0, 3, -20, 638 },
			["Lavablob|pagle"] = { 0, 3, -4, 677 },
			["Nebubanana|raden"] = { 0, 3, -20, 639 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 466 },
			["Haileyy|raden"] = { 0, 2, 0, 85 },
			["Jackelinc|pagle"] = { 0, 2, -4, 91 },
			["Møonxz|raden"] = { 2, 0, 26, 466 },
			["Tamerac|raden"] = { 2, 0, 4, 92 },
			["Bouddha|raden"] = { 1, 0, 5, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 885 },
			["Atreyuz|galakras"] = { 11, 9, 13, 742 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 742 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 826 },
			["Slumpfoo|raden"] = { 7, 10, 30, 826 },
			["Champmage|raden"] = { 7, 6, -34, 826 },
			["Xandxr|raden"] = { 7, 6, 148, 826 },
			["Cconsequence|raden"] = { 7, 5, 4, 946 },
			["Brètt|raden"] = { 7, 4, 148, 826 },
			["Firegegg|pagle"] = { 2, 9, 29, 1271 },
			["Piratepete|raden"] = { 7, 3, 127, 1186 },
			["Aisten|galakras"] = { 5, 4, 5, 701 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 698 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 753 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 1006 },
			["Leddyx|pagle"] = { 3, 6, 4, 753 },
			["Statticw|arugal-au"] = { 6, 3, 21, 1022 },
			["Daddypompum|raden"] = { 7, 1, 101, 826 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1436 },
			["Spongeboby|pagle"] = { 7, 1, 35, 826 },
			["Teatable|raden"] = { 8, 0, 25, 688 },
			["Huntardspec|raden"] = { 1, 6, -26, 1067 },
			["Nuzzles|raden"] = { 3, 4, 3, 747 },
			["Sadarade|raden"] = { 3, 4, -6, 747 },
			["Haileyy|raden"] = { 3, 3, 38, 85 },
			["Nattypriest|pagle"] = { 6, 0, 64, 1015 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1258 },
			["Djswaglordz|raden"] = { 3, 2, 68, 848 },
			["Jackelinc|pagle"] = { 1, 4, 6, 91 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 466 },
			["Saintarmor|pagle"] = { 3, 2, -18, 959 },
			["Deedaniels|raden"] = { 3, 1, 17, 1104 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 646 },
			["Scarykitty|raden"] = { 4, 0, 13, 627 },
			["Headchef|raden"] = { 0, 3, -20, 638 },
			["Jumpercablez|raden"] = { 3, 0, 23, 1414 },
			["Lavablob|pagle"] = { 0, 3, -4, 677 },
			["Nebubanana|raden"] = { 0, 3, -20, 639 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1291 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 841 },
			["Bbqwingz|raden"] = { 1, 1, 9, 724 },
			["Chotter|pagle"] = { 0, 2, -17, 1306 },
			["Damacus|raden"] = { 1, 1, 3, 877 },
			["Dohrow|pagle"] = { 1, 1, 2, 829 },
			["Møonxz|raden"] = { 2, 0, 26, 466 },
			["Phöoba|pagle"] = { 1, 1, 0, 831 },
			["Qrux|pagle"] = { 1, 1, 3, 876 },
			["Statt|arugal-au"] = { 0, 2, -7, 982 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1060 },
			["Tamerac|raden"] = { 2, 0, 4, 92 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 1006 },
			["Bouddha|raden"] = { 1, 0, 5, 466 },
			["Buckup|pagle"] = { 0, 1, -3, 948 },
			["Dat|raden"] = { 1, 0, 9, 731 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1366 },
		},
	},
}

