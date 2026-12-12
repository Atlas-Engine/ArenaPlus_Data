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
	built = 1797112795,
	builtText = "2026-12-12 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 5, 1, 17, 46 },
			["Cobrä|pagle"] = { 0, 5, -23, 52 },
			["Skrylur|pagle"] = { 0, 5, -23, 52 },
			["Bdx|raden"] = { 3, 0, 6, 46 },
			["Hifukface|raden"] = { 2, 0, 12, 46 },
			["Simplebleeds|raden"] = { 1, 1, 16, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 5, 1, 17, 46 },
			["Hifukface|raden"] = { 5, 1, 40, 46 },
			["Cobrä|pagle"] = { 0, 5, -23, 52 },
			["Skrylur|pagle"] = { 0, 5, -23, 52 },
			["Bdx|raden"] = { 3, 0, 6, 46 },
			["Kelmight|pagle"] = { 1, 2, -10, 78 },
			["Poixon|pagle"] = { 1, 2, -10, 78 },
			["Simplebleeds|raden"] = { 1, 1, 16, 46 },
			["Soulreap|raden"] = { 0, 1, -6, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 301 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 301 },
			["Tomtwocox|raden"] = { 6, 2, 3, 251 },
			["Fatmanscoop|raden"] = { 5, 1, 17, 46 },
			["Hifukface|raden"] = { 5, 1, 40, 46 },
			["Cobrä|pagle"] = { 0, 5, -23, 52 },
			["Skrylur|pagle"] = { 0, 5, -23, 52 },
			["Bdx|raden"] = { 3, 0, 6, 46 },
			["Kelmight|pagle"] = { 1, 2, -10, 78 },
			["Poixon|pagle"] = { 1, 2, -10, 78 },
			["Simplebleeds|raden"] = { 1, 1, 16, 46 },
			["Soulreap|raden"] = { 0, 1, -6, 85 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 301 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 301 },
			["Tomtwocox|raden"] = { 6, 2, 3, 251 },
			["Fatmanscoop|raden"] = { 5, 1, 17, 46 },
			["Hifukface|raden"] = { 5, 1, 40, 46 },
			["Jimcramer|raden"] = { 3, 3, -17, 678 },
			["Nebupeach|nazgrim"] = { 3, 3, -1, 668 },
			["Cobrä|pagle"] = { 0, 5, -23, 52 },
			["Skrylur|pagle"] = { 0, 5, -23, 52 },
			["Bdx|raden"] = { 3, 0, 6, 46 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 700 },
			["Kelmight|pagle"] = { 1, 2, -10, 78 },
			["Poixon|pagle"] = { 1, 2, -10, 78 },
			["Slumpfoo|raden"] = { 1, 2, 6, 700 },
			["Branco|raden"] = { 2, 0, 7, 586 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 586 },
			["Simplebleeds|raden"] = { 1, 1, 16, 46 },
			["Soulreap|raden"] = { 0, 1, -6, 85 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 766 },
			["Roaches|raden"] = { 17, 22, -32, 871 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 668 },
			["Saintarmor|pagle"] = { 14, 11, 39, 1066 },
			["Jimcramer|raden"] = { 12, 11, -22, 678 },
			["Moneymay|pagle"] = { 9, 14, -21, 1134 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1128 },
			["Chotter|pagle"] = { 3, 16, -5, 766 },
			["Stattic|arugal-au"] = { 10, 9, -12, 750 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 586 },
			["Zuragoo|pagle"] = { 6, 12, 1, 801 },
			["Technique|raden"] = { 14, 3, 53, 1075 },
			["Cvs|raden"] = { 8, 6, 139, 1086 },
			["Musician|raden"] = { 8, 5, 26, 881 },
			["Stealurgirl|raden"] = { 8, 5, 26, 881 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 914 },
			["Darkferocity|pagle"] = { 3, 9, 38, 946 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 977 },
			["Reckington|raden"] = { 10, 2, -30, 775 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 762 },
			["Atreyuz|galakras"] = { 7, 4, 34, 1018 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 1053 },
			["Codiplay|pagle"] = { 4, 6, 6, 1095 },
			["Damacus|raden"] = { 4, 5, -19, 994 },
			["Glinna|raden"] = { 7, 2, -15, 1062 },
			["Qrux|pagle"] = { 4, 5, -19, 994 },
			["Flexismx|pagle"] = { 2, 6, -7, 301 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 766 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 586 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 301 },
			["Tomtwocox|raden"] = { 6, 2, 3, 251 },
			["Fingerplay|galakras"] = { 2, 5, -15, 1074 },
			["Mistyxo|raden"] = { 5, 2, -11, 1005 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1126 },
			["Sadarade|raden"] = { 6, 1, 49, 921 },
			["Statticw|arugal-au"] = { 5, 2, 2, 735 },
			["Westjet|raden"] = { 4, 3, 74, 1005 },
			["Fatmanscoop|raden"] = { 5, 1, 17, 46 },
			["Hifukface|raden"] = { 5, 1, 40, 46 },
			["Atiko|galakras"] = { 0, 5, -30, 941 },
			["Cobrä|pagle"] = { 0, 5, -23, 52 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 999 },
			["Reckology|raden"] = { 3, 2, -8, 1059 },
			["Skrylur|pagle"] = { 0, 5, -23, 52 },
			["Bdx|raden"] = { 4, 0, 17, 46 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 1013 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 946 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1229 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 700 },
			["Kelmight|pagle"] = { 1, 2, -10, 78 },
			["Laranja|raden"] = { 0, 3, -28, 1126 },
			["Poixon|pagle"] = { 1, 2, -10, 78 },
			["Slumpfoo|raden"] = { 1, 2, 6, 700 },
			["Volcoom|pagle"] = { 0, 3, -20, 1213 },
			["Aisten|galakras"] = { 0, 2, -18, 988 },
			["Branco|raden"] = { 2, 0, 7, 586 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1306 },
			["Nguyen|raden"] = { 2, 0, 19, 1306 },
			["Simplebleeds|raden"] = { 1, 1, 16, 46 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1346 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1335 },
			["Sombodee|pagle"] = { 0, 1, -4, 1126 },
			["Soulreap|raden"] = { 0, 1, -6, 85 },
		},
	},
}

