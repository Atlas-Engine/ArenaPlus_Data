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
	built = 1797793186,
	builtText = "2026-12-20 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 25 },
			["Jackelinc|pagle"] = { 0, 2, -4, 31 },
			["Tamerac|raden"] = { 2, 0, 4, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 25 },
			["Jackelinc|pagle"] = { 0, 2, -4, 31 },
			["Tamerac|raden"] = { 2, 0, 4, 32 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Haileyy|raden"] = { 0, 2, 0, 25 },
			["Jackelinc|pagle"] = { 0, 2, -4, 31 },
			["Tamerac|raden"] = { 2, 0, 4, 32 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Aisten|galakras"] = { 5, 4, 5, 641 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 638 },
			["Teatable|raden"] = { 8, 0, 25, 628 },
			["Fíngerplay|galakras"] = { 2, 4, 3, 693 },
			["Leddyx|pagle"] = { 2, 4, 6, 693 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 586 },
			["Scarykitty|raden"] = { 4, 0, 13, 567 },
			["Headchef|raden"] = { 0, 3, -20, 578 },
			["Lavablob|pagle"] = { 0, 3, -4, 617 },
			["Nebubanana|raden"] = { 0, 3, -20, 579 },
			["Nuzzles|raden"] = { 0, 3, -20, 687 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 406 },
			["Sadarade|raden"] = { 0, 3, -23, 687 },
			["Atreyuz|galakras"] = { 2, 0, 6, 682 },
			["Bbqwingz|raden"] = { 1, 1, 9, 664 },
			["Dankenbrew|lei-shen"] = { 2, 0, 6, 682 },
			["Haileyy|raden"] = { 0, 2, 0, 25 },
			["Jackelinc|pagle"] = { 0, 2, -4, 31 },
			["Møonxz|raden"] = { 2, 0, 26, 406 },
			["Tamerac|raden"] = { 2, 0, 4, 32 },
			["Bouddha|raden"] = { 1, 0, 5, 406 },
			["Dat|raden"] = { 1, 0, 9, 671 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 825 },
			["Atreyuz|galakras"] = { 11, 9, 13, 682 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 682 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 766 },
			["Slumpfoo|raden"] = { 7, 10, 30, 766 },
			["Champmage|raden"] = { 7, 6, -34, 766 },
			["Xandxr|raden"] = { 7, 6, 148, 766 },
			["Cconsequence|raden"] = { 7, 5, 4, 886 },
			["Brètt|raden"] = { 7, 4, 148, 766 },
			["Firegegg|pagle"] = { 2, 9, 29, 1211 },
			["Piratepete|raden"] = { 7, 3, 127, 1126 },
			["Aisten|galakras"] = { 5, 4, 5, 641 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 638 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 693 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 946 },
			["Leddyx|pagle"] = { 3, 6, 4, 693 },
			["Statticw|arugal-au"] = { 6, 3, 21, 962 },
			["Daddypompum|raden"] = { 7, 1, 101, 766 },
			["Dominis|lei-shen"] = { 7, 1, 60, 1376 },
			["Jumpercablez|raden"] = { 7, 1, 56, 1354 },
			["Spongeboby|pagle"] = { 7, 1, 35, 766 },
			["Teatable|raden"] = { 8, 0, 25, 628 },
			["Huntardspec|raden"] = { 1, 6, -26, 1007 },
			["Nuzzles|raden"] = { 3, 4, 3, 687 },
			["Sadarade|raden"] = { 3, 4, -6, 687 },
			["Haileyy|raden"] = { 3, 3, 38, 25 },
			["Nattypriest|pagle"] = { 6, 0, 64, 955 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 1198 },
			["Djswaglordz|raden"] = { 3, 2, 68, 788 },
			["Jackelinc|pagle"] = { 1, 4, 6, 31 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 406 },
			["Saintarmor|pagle"] = { 3, 2, -18, 899 },
			["Deedaniels|raden"] = { 3, 1, 17, 1044 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 586 },
			["Scarykitty|raden"] = { 4, 0, 13, 567 },
			["Electabuzz|raden"] = { 2, 1, -2, 1402 },
			["Headchef|raden"] = { 0, 3, -20, 578 },
			["Lavablob|pagle"] = { 0, 3, -4, 617 },
			["Nebubanana|raden"] = { 0, 3, -20, 579 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 1231 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 781 },
			["Bbqwingz|raden"] = { 1, 1, 9, 664 },
			["Chotter|pagle"] = { 0, 2, -17, 1246 },
			["Damacus|raden"] = { 1, 1, 3, 817 },
			["Dohrow|pagle"] = { 1, 1, 2, 769 },
			["Møonxz|raden"] = { 2, 0, 26, 406 },
			["Phöoba|pagle"] = { 1, 1, 0, 771 },
			["Qrux|pagle"] = { 1, 1, 3, 816 },
			["Statt|arugal-au"] = { 0, 2, -7, 922 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1000 },
			["Tamerac|raden"] = { 2, 0, 4, 32 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 946 },
			["Bouddha|raden"] = { 1, 0, 5, 406 },
			["Buckup|pagle"] = { 0, 1, -3, 888 },
			["Dat|raden"] = { 1, 0, 9, 671 },
			["Maddlexie|pagle"] = { 1, 0, 5, 1306 },
		},
	},
}

