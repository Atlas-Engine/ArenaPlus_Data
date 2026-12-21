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
	built = 1797814790,
	builtText = "2026-12-20 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jimmyjunya|raden"] = { 5, 3, -7, 2 },
			["Prettigood|raden"] = { 2, 2, 0, 46 },
			["Cvs|raden"] = { 2, 1, 40, 46 },
			["Livekirkly|raden"] = { 3, 0, 25, 46 },
			["Vengance|raden"] = { 2, 1, 41, 46 },
			["Killstrike|immerseus"] = { 0, 1, -3, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 10, -66, 101 },
			["Blankisa|raden"] = { 11, 2, 96, 97 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 2 },
			["Jujubeanz|raden"] = { 6, 2, 49, 87 },
			["Deedaniels|raden"] = { 6, 0, 39, 131 },
			["Ngmi|pagle"] = { 1, 5, -28, 95 },
			["Protmain|raden"] = { 1, 5, -39, 95 },
			["Prettigood|raden"] = { 2, 2, 0, 46 },
			["Cvs|raden"] = { 2, 1, 40, 46 },
			["Livekirkly|raden"] = { 3, 0, 25, 46 },
			["Vengance|raden"] = { 2, 1, 41, 46 },
			["Deadlifta|pagle"] = { 2, 0, 23, 101 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 115 },
			["Killstrike|immerseus"] = { 0, 1, -3, 22 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 10, -66, 101 },
			["Blankisa|raden"] = { 11, 2, 96, 97 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 2 },
			["Jujubeanz|raden"] = { 6, 2, 49, 87 },
			["Deedaniels|raden"] = { 6, 0, 39, 131 },
			["Ngmi|pagle"] = { 1, 5, -28, 95 },
			["Protmain|raden"] = { 1, 5, -39, 95 },
			["Prettigood|raden"] = { 2, 2, 0, 46 },
			["Cvs|raden"] = { 2, 1, 40, 46 },
			["Livekirkly|raden"] = { 3, 0, 25, 46 },
			["Vengance|raden"] = { 2, 1, 41, 46 },
			["Deadlifta|pagle"] = { 2, 0, 23, 101 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 115 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 226 },
			["Killstrike|immerseus"] = { 0, 1, -3, 22 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 5, 12, -70, 101 },
			["Blankisa|raden"] = { 11, 2, 96, 97 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 2 },
			["Jujubeanz|raden"] = { 6, 2, 49, 87 },
			["Deedaniels|raden"] = { 6, 0, 39, 131 },
			["Ngmi|pagle"] = { 1, 5, -28, 95 },
			["Protmain|raden"] = { 1, 5, -39, 95 },
			["Prettigood|raden"] = { 2, 2, 0, 46 },
			["Cvs|raden"] = { 2, 1, 40, 46 },
			["Livekirkly|raden"] = { 3, 0, 25, 46 },
			["Vengance|raden"] = { 2, 1, 41, 46 },
			["Deadlifta|pagle"] = { 2, 0, 23, 101 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 115 },
			["Haileyy|raden"] = { 0, 2, 0, 385 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 226 },
			["Tamerac|raden"] = { 2, 0, 4, 392 },
			["Killstrike|immerseus"] = { 0, 1, -3, 22 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingrplay|raden"] = { 9, 14, 62, 1185 },
			["Atreyuz|galakras"] = { 11, 9, 13, 1042 },
			["Dankenbrew|lei-shen"] = { 11, 9, 13, 1042 },
			["Jackelinc|pagle"] = { 5, 12, -70, 101 },
			["Nebupeach|nazgrim"] = { 7, 10, -30, 1126 },
			["Slumpfoo|raden"] = { 7, 10, 30, 1126 },
			["Blankisa|raden"] = { 11, 2, 96, 97 },
			["Champmage|raden"] = { 7, 6, -34, 1126 },
			["Xandxr|raden"] = { 7, 6, 148, 1126 },
			["Brètt|raden"] = { 7, 4, 148, 1126 },
			["Deedaniels|raden"] = { 9, 1, 56, 131 },
			["Aisten|galakras"] = { 5, 4, 5, 1001 },
			["Dankenstein|lei-shen"] = { 5, 4, 21, 998 },
			["Fíngerplay|galakras"] = { 3, 6, -1, 1053 },
			["Juliuscaesar|pagle"] = { 6, 3, 26, 1306 },
			["Leddyx|pagle"] = { 3, 6, 4, 1053 },
			["Statticw|arugal-au"] = { 6, 3, 21, 1322 },
			["Daddypompum|raden"] = { 7, 1, 101, 1126 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 2 },
			["Jujubeanz|raden"] = { 6, 2, 49, 87 },
			["Spongeboby|pagle"] = { 7, 1, 35, 1126 },
			["Teatable|raden"] = { 8, 0, 25, 988 },
			["Huntardspec|raden"] = { 1, 6, -26, 1367 },
			["Nuzzles|raden"] = { 3, 4, 3, 1047 },
			["Sadarade|raden"] = { 3, 4, -6, 1047 },
			["Haileyy|raden"] = { 3, 3, 38, 385 },
			["Nattypriest|pagle"] = { 6, 0, 64, 1315 },
			["Ngmi|pagle"] = { 1, 5, -28, 95 },
			["Protmain|raden"] = { 1, 5, -39, 95 },
			["Djswaglordz|raden"] = { 3, 2, 68, 1148 },
			["Saintarmor|pagle"] = { 3, 2, -18, 1259 },
			["Nebuboom|nazgrim"] = { 1, 3, 6, 946 },
			["Prettigood|raden"] = { 2, 2, 0, 46 },
			["Scarykitty|raden"] = { 4, 0, 13, 927 },
			["Cconsequence|raden"] = { 0, 3, -18, 1246 },
			["Cvs|raden"] = { 2, 1, 40, 46 },
			["Headchef|raden"] = { 0, 3, -20, 938 },
			["Lavablob|pagle"] = { 0, 3, -4, 977 },
			["Livekirkly|raden"] = { 3, 0, 25, 46 },
			["Nebubanana|raden"] = { 0, 3, -20, 939 },
			["Pzychoze|lei-shen"] = { 3, 0, 37, 766 },
			["Statticdr|arugal-au"] = { 2, 1, 17, 1141 },
			["Vengance|raden"] = { 2, 1, 41, 46 },
			["Bbqwingz|raden"] = { 1, 1, 9, 1024 },
			["Damacus|raden"] = { 1, 1, 3, 1177 },
			["Deadlifta|pagle"] = { 2, 0, 23, 101 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 115 },
			["Dohrow|pagle"] = { 1, 1, 2, 1129 },
			["Møonxz|raden"] = { 2, 0, 26, 766 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 226 },
			["Phöoba|pagle"] = { 1, 1, 0, 1131 },
			["Qrux|pagle"] = { 1, 1, 3, 1176 },
			["Statt|arugal-au"] = { 0, 2, -7, 1282 },
			["Stattic|arugal-au"] = { 0, 2, -32, 1360 },
			["Tamerac|raden"] = { 2, 0, 4, 392 },
			["Ynweaver|nazgrim"] = { 0, 2, -29, 1306 },
			["Bouddha|raden"] = { 1, 0, 5, 766 },
			["Buckup|pagle"] = { 0, 1, -3, 1248 },
			["Dat|raden"] = { 1, 0, 9, 1031 },
			["Killstrike|immerseus"] = { 0, 1, -3, 22 },
		},
	},
}

