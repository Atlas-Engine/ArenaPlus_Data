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
	built = 1796943591,
	builtText = "2026-12-10 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 7, 1, 46, 38 },
			["Sheerwill|pagle"] = { 7, 1, 23, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 15, 1, 79, 38 },
			["Sheerwill|pagle"] = { 14, 1, 42, 52 },
			["Jung|immerseus"] = { 1, 2, 9, 120 },
			["Regd|nazgrim"] = { 1, 2, -8, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 16, 1, 81, 38 },
			["Sheerwill|pagle"] = { 14, 1, 42, 52 },
			["Drogon|immerseus"] = { 0, 5, -28, 258 },
			["Gomorrh|raden"] = { 5, 0, 81, 257 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 258 },
			["Jung|immerseus"] = { 1, 2, 9, 120 },
			["Regd|nazgrim"] = { 1, 2, -8, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 16, 1, 81, 38 },
			["Sheerwill|pagle"] = { 14, 1, 42, 52 },
			["Crepes|pagle"] = { 2, 4, 3, 646 },
			["Lunchmeat|nazgrim"] = { 1, 5, -14, 646 },
			["Zuragoo|pagle"] = { 1, 5, -17, 652 },
			["Drogon|immerseus"] = { 0, 5, -28, 258 },
			["Gomorrh|raden"] = { 5, 0, 81, 257 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 258 },
			["Jung|immerseus"] = { 1, 2, 9, 120 },
			["Regd|nazgrim"] = { 1, 2, -8, 106 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 23, 29, 56, 1145 },
			["Møønzx|galakras"] = { 29, 5, 113, 38 },
			["Atreyuz|galakras"] = { 10, 13, -40, 987 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 985 },
			["Lunchmeat|nazgrim"] = { 5, 17, -17, 646 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 824 },
			["Reckology|raden"] = { 15, 6, 6, 824 },
			["Statticw|arugal-au"] = { 15, 5, 17, 779 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1138 },
			["Moneymay|pagle"] = { 5, 10, -22, 1138 },
			["Sheerwill|pagle"] = { 14, 1, 42, 52 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 723 },
			["Zuragoo|pagle"] = { 2, 11, -29, 652 },
			["Proudgoyim|raden"] = { 5, 6, 112, 1247 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1281 },
			["Cvs|raden"] = { 6, 4, 105, 1417 },
			["Guanyîn|raden"] = { 6, 4, 1, 963 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 964 },
			["Regd|nazgrim"] = { 1, 9, -24, 106 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1377 },
			["Electabuzz|raden"] = { 4, 5, -34, 1121 },
			["Pablosanchez|raden"] = { 4, 5, -23, 1118 },
			["Reckington|raden"] = { 9, 0, 22, 968 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 968 },
			["Dunkyb|raden"] = { 8, 0, 38, 1283 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 1005 },
			["Arator|nazgrim"] = { 0, 7, 0, 1397 },
			["Grássburner|pagle"] = { 4, 3, 6, 1366 },
			["Whisper|raden"] = { 3, 4, 51, 1186 },
			["Crepes|pagle"] = { 2, 4, 3, 646 },
			["Drogon|immerseus"] = { 0, 5, -28, 258 },
			["Fingérplay|galakras"] = { 3, 2, 4, 1047 },
			["Gomorrh|raden"] = { 5, 0, 81, 257 },
			["Jung|immerseus"] = { 1, 4, 9, 120 },
			["Lvl|raden"] = { 5, 0, 37, 908 },
			["Nøved|pagle"] = { 3, 2, 25, 1049 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1205 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 258 },
			["Verdex|raden"] = { 5, 0, 41, 826 },
			["Boofed|raden"] = { 4, 0, 20, 1245 },
			["Butthuff|pagle"] = { 0, 4, -17, 863 },
			["Chotter|pagle"] = { 2, 2, 28, 1080 },
			["Tamerak|raden"] = { 3, 1, 39, 1170 },
			["Blaggie|galakras"] = { 2, 1, 7, 905 },
			["Brocodex|raden"] = { 0, 3, -21, 826 },
			["Codiplay|pagle"] = { 2, 1, 10, 723 },
			["Møonxz|raden"] = { 2, 1, 12, 1276 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 876 },
			["Icelancer|pagle"] = { 0, 2, -25, 1036 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1261 },
			["Nguyen|raden"] = { 0, 2, -31, 826 },
			["Slumplord|raden"] = { 2, 0, 32, 909 },
			["Supaawar|pagle"] = { 1, 1, 21, 1296 },
			["Ashkaash|raden"] = { 0, 1, -12, 948 },
			["Farcough|galakras"] = { 0, 1, -5, 817 },
			["Huntardspec|raden"] = { 0, 1, -2, 1334 },
			["Kiluminati|pagle"] = { 0, 1, 0, 914 },
			["Savvy|immerseus"] = { 1, 0, 4, 1188 },
			["Stattic|arugal-au"] = { 0, 1, -18, 758 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 646 },
		},
	},
}

