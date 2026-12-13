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
	built = 1797123591,
	builtText = "2026-12-12 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cohenx|pagle"] = { 1, 4, -12, 24 },
			["Tytlefight|pagle"] = { 1, 4, -12, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cohenx|pagle"] = { 1, 4, -12, 24 },
			["Tytlefight|pagle"] = { 1, 4, -12, 24 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 66 },
			["Pablosanchez|raden"] = { 0, 3, -34, 91 },
			["Strikebike|pagle"] = { 1, 2, 21, 63 },
			["Fatmanscoop|raden"] = { 2, 0, 9, 97 },
			["Hifukface|raden"] = { 2, 0, 18, 103 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 7, 1, 26, 97 },
			["Hifukface|raden"] = { 7, 1, 58, 103 },
			["Cobrä|pagle"] = { 0, 5, -23, 232 },
			["Cohenx|pagle"] = { 1, 4, -12, 24 },
			["Skrylur|pagle"] = { 0, 5, -23, 232 },
			["Tytlefight|pagle"] = { 1, 4, -12, 24 },
			["Bdx|raden"] = { 3, 0, 6, 226 },
			["Kelmight|pagle"] = { 1, 2, -10, 258 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 66 },
			["Pablosanchez|raden"] = { 0, 3, -34, 91 },
			["Poixon|pagle"] = { 1, 2, -10, 258 },
			["Strikebike|pagle"] = { 1, 2, 21, 63 },
			["Simplebleeds|raden"] = { 1, 1, 16, 226 },
			["Soulreap|raden"] = { 0, 1, -6, 265 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 7, 1, 26, 97 },
			["Flexismx|pagle"] = { 2, 6, -7, 481 },
			["Hifukface|raden"] = { 7, 1, 58, 103 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 481 },
			["Tomtwocox|raden"] = { 6, 2, 3, 431 },
			["Cobrä|pagle"] = { 0, 5, -23, 232 },
			["Cohenx|pagle"] = { 1, 4, -12, 24 },
			["Skrylur|pagle"] = { 0, 5, -23, 232 },
			["Tytlefight|pagle"] = { 1, 4, -12, 24 },
			["Bdx|raden"] = { 3, 0, 6, 226 },
			["Kelmight|pagle"] = { 1, 2, -10, 258 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 66 },
			["Pablosanchez|raden"] = { 0, 3, -34, 91 },
			["Poixon|pagle"] = { 1, 2, -10, 258 },
			["Strikebike|pagle"] = { 1, 2, 21, 63 },
			["Simplebleeds|raden"] = { 1, 1, 16, 226 },
			["Soulreap|raden"] = { 0, 1, -6, 265 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 946 },
			["Roaches|raden"] = { 17, 22, -32, 1051 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 848 },
			["Saintarmor|pagle"] = { 14, 11, 39, 1246 },
			["Jimcramer|raden"] = { 12, 11, -22, 858 },
			["Moneymay|pagle"] = { 9, 14, -21, 1314 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1308 },
			["Chotter|pagle"] = { 3, 16, -5, 946 },
			["Stattic|arugal-au"] = { 10, 9, -12, 930 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 766 },
			["Zuragoo|pagle"] = { 6, 12, 1, 981 },
			["Technique|raden"] = { 14, 3, 53, 1255 },
			["Musician|raden"] = { 8, 5, 26, 1061 },
			["Stealurgirl|raden"] = { 8, 5, 26, 1061 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 1094 },
			["Cvs|raden"] = { 6, 6, 100, 1266 },
			["Darkferocity|pagle"] = { 3, 9, 38, 1126 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 1157 },
			["Reckington|raden"] = { 10, 2, -30, 955 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 942 },
			["Atreyuz|galakras"] = { 7, 4, 34, 1198 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 1233 },
			["Codiplay|pagle"] = { 4, 6, 6, 1275 },
			["Damacus|raden"] = { 4, 5, -19, 1174 },
			["Qrux|pagle"] = { 4, 5, -19, 1173 },
			["Fatmanscoop|raden"] = { 7, 1, 26, 97 },
			["Flexismx|pagle"] = { 2, 6, -7, 481 },
			["Hifukface|raden"] = { 7, 1, 58, 103 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 946 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 766 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 481 },
			["Tomtwocox|raden"] = { 6, 2, 3, 431 },
			["Fingerplay|galakras"] = { 2, 5, -15, 1254 },
			["Mistyxo|raden"] = { 5, 2, -11, 1185 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1306 },
			["Sadarade|raden"] = { 6, 1, 49, 1101 },
			["Statticw|arugal-au"] = { 5, 2, 2, 915 },
			["Westjet|raden"] = { 4, 3, 74, 1185 },
			["Atiko|galakras"] = { 0, 5, -30, 1121 },
			["Cobrä|pagle"] = { 0, 5, -23, 232 },
			["Cohenx|pagle"] = { 1, 4, -12, 24 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 1179 },
			["Reckology|raden"] = { 3, 2, -8, 1239 },
			["Skrylur|pagle"] = { 0, 5, -23, 232 },
			["Tytlefight|pagle"] = { 1, 4, -12, 24 },
			["Bdx|raden"] = { 4, 0, 17, 226 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 1193 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 1126 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1409 },
			["Glinna|raden"] = { 1, 2, -39, 1241 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 880 },
			["Kelmight|pagle"] = { 1, 2, -10, 258 },
			["Laranja|raden"] = { 0, 3, -28, 1306 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 66 },
			["Pablosanchez|raden"] = { 0, 3, -34, 91 },
			["Poixon|pagle"] = { 1, 2, -10, 258 },
			["Slumpfoo|raden"] = { 1, 2, 6, 880 },
			["Strikebike|pagle"] = { 1, 2, 21, 63 },
			["Volcoom|pagle"] = { 0, 3, -20, 1393 },
			["Aisten|galakras"] = { 0, 2, -18, 1168 },
			["Branco|raden"] = { 2, 0, 7, 766 },
			["Simplebleeds|raden"] = { 1, 1, 16, 226 },
			["Sombodee|pagle"] = { 0, 1, -4, 1306 },
			["Soulreap|raden"] = { 0, 1, -6, 265 },
		},
	},
}

