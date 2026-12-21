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
	built = 1797811186,
	builtText = "2026-12-20 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 10, -66, 40 },
			["Blankisa|raden"] = { 11, 2, 96, 37 },
			["Jujubeanz|raden"] = { 6, 2, 49, 27 },
			["Ngmi|pagle"] = { 1, 5, -28, 35 },
			["Protmain|raden"] = { 1, 5, -39, 35 },
			["Deadlifta|pagle"] = { 2, 0, 23, 41 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 10, -66, 40 },
			["Blankisa|raden"] = { 11, 2, 96, 37 },
			["Jujubeanz|raden"] = { 6, 2, 49, 27 },
			["Deedaniels|raden"] = { 6, 0, 39, 71 },
			["Ngmi|pagle"] = { 1, 5, -28, 35 },
			["Protmain|raden"] = { 1, 5, -39, 35 },
			["Deadlifta|pagle"] = { 2, 0, 23, 41 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 55 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 12, -70, 40 },
			["Blankisa|raden"] = { 11, 2, 96, 37 },
			["Jujubeanz|raden"] = { 6, 2, 49, 27 },
			["Deedaniels|raden"] = { 6, 0, 39, 71 },
			["Ngmi|pagle"] = { 1, 5, -28, 35 },
			["Protmain|raden"] = { 1, 5, -39, 35 },
			["Deadlifta|pagle"] = { 2, 0, 23, 41 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 55 },
			["Haileyy|raden"] = { 0, 2, 0, 325 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 166 },
			["Tamerac|raden"] = { 2, 0, 4, 332 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 12, -70, 40 },
			["Blankisa|raden"] = { 11, 2, 96, 37 },
			["Jujubeanz|raden"] = { 6, 2, 49, 27 },
			["Deedaniels|raden"] = { 6, 0, 39, 71 },
			["Ngmi|pagle"] = { 1, 5, -28, 35 },
			["Protmain|raden"] = { 1, 5, -39, 35 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 706 },
			["Deadlifta|pagle"] = { 2, 0, 23, 41 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 55 },
			["Haileyy|raden"] = { 0, 2, 0, 325 },
			["Møonxz|raden"] = { 2, 0, 26, 706 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 166 },
			["Tamerac|raden"] = { 2, 0, 4, 332 },
			["Bouddha|raden"] = { 1, 0, 5, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 1125 },
			["Atreyuz|galakras"] = { 11, 9, 13, 982 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 982 },
			["Jackelinc|pagle"] = { 6, 14, -60, 40 },
			["Nebupeach|nazgrim"] = { 9, 10, -17, 1066 },
			["Slumpfoo|raden"] = { 7, 10, 30, 1066 },
			["Blankisa|raden"] = { 11, 2, 96, 37 },
			["Champmage|raden"] = { 7, 6, -34, 1066 },
			["Xandxr|raden"] = { 7, 6, 148, 1066 },
			["Brètt|raden"] = { 7, 4, 148, 1066 },
			["Deedaniels|raden"] = { 9, 1, 56, 71 },
			["Piratepete|raden"] = { 7, 3, 127, 1426 },
			["Aisten|galakras"] = { 5, 4, 5, 941 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 938 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 993 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 1246 },
			["Leddyx|pagle"] = { 3, 6, 4, 993 },
			["Statticw|arugal-au"] = { 6, 3, 21, 1262 },
			["Daddypompum|raden"] = { 7, 1, 101, 1066 },
			["Jujubeanz|raden"] = { 6, 2, 49, 27 },
			["Spongeboby|pagle"] = { 7, 1, 35, 1066 },
			["Teatable|raden"] = { 8, 0, 25, 928 },
			["Huntardspec|raden"] = { 1, 6, -26, 1307 },
			["Nuzzles|raden"] = { 3, 4, 3, 987 },
			["Sadarade|raden"] = { 3, 4, -6, 987 },
			["Haileyy|raden"] = { 3, 3, 38, 325 },
			["Nattypriest|pagle"] = { 6, 0, 64, 1255 },
			["Ngmi|pagle"] = { 1, 5, -28, 35 },
			["Protmain|raden"] = { 1, 5, -39, 35 },
			["Djswaglordz|raden"] = { 3, 2, 68, 1088 },
			["Pzychoze|lei-shen"] = { 3, 2, 19, 706 },
			["Saintarmor|pagle"] = { 3, 2, -18, 1199 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 886 },
			["Scarykitty|raden"] = { 4, 0, 13, 867 },
			["Cconsequence|raden"] = { 0, 3, -18, 1186 },
			["Headchef|raden"] = { 0, 3, -20, 878 },
			["Lavablob|pagle"] = { 0, 3, -4, 917 },
			["Nebubanana|raden"] = { 0, 3, -20, 879 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 1081 },
			["Bbqwingz|raden"] = { 1, 1, 9, 964 },
			["Damacus|raden"] = { 1, 1, 3, 1117 },
			["Deadlifta|pagle"] = { 2, 0, 23, 41 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 55 },
			["Dohrow|pagle"] = { 1, 1, 2, 1069 },
			["Møonxz|raden"] = { 2, 0, 26, 706 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 166 },
			["Phöoba|pagle"] = { 1, 1, 0, 1071 },
			["Qrux|pagle"] = { 1, 1, 3, 1116 },
			["Statt|arugal-au"] = { 0, 2, -7, 1222 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1300 },
			["Tamerac|raden"] = { 2, 0, 4, 332 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 1246 },
			["Bouddha|raden"] = { 1, 0, 5, 706 },
			["Buckup|pagle"] = { 0, 1, -3, 1188 },
			["Dat|raden"] = { 1, 0, 9, 971 },
		},
	},
}

