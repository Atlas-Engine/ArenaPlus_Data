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
	built = 1797119988,
	builtText = "2026-12-12 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mistafistuh|pagle"] = { 1, 2, 7, 6 },
			["Pablosanchez|raden"] = { 0, 3, -34, 31 },
			["Fatmanscoop|raden"] = { 2, 0, 9, 37 },
			["Hifukface|raden"] = { 2, 0, 18, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 7, 1, 26, 37 },
			["Cobrä|pagle"] = { 0, 5, -23, 172 },
			["Skrylur|pagle"] = { 0, 5, -23, 172 },
			["Hifukface|raden"] = { 4, 0, 30, 42 },
			["Bdx|raden"] = { 3, 0, 6, 166 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 6 },
			["Pablosanchez|raden"] = { 0, 3, -34, 31 },
			["Simplebleeds|raden"] = { 1, 1, 16, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 7, 1, 26, 37 },
			["Hifukface|raden"] = { 7, 1, 58, 42 },
			["Cobrä|pagle"] = { 0, 5, -23, 172 },
			["Skrylur|pagle"] = { 0, 5, -23, 172 },
			["Bdx|raden"] = { 3, 0, 6, 166 },
			["Kelmight|pagle"] = { 1, 2, -10, 198 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 6 },
			["Pablosanchez|raden"] = { 0, 3, -34, 31 },
			["Poixon|pagle"] = { 1, 2, -10, 198 },
			["Simplebleeds|raden"] = { 1, 1, 16, 166 },
			["Soulreap|raden"] = { 0, 1, -6, 205 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 7, 1, 26, 37 },
			["Flexismx|pagle"] = { 2, 6, -7, 421 },
			["Hifukface|raden"] = { 7, 1, 58, 42 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 421 },
			["Tomtwocox|raden"] = { 6, 2, 3, 371 },
			["Cobrä|pagle"] = { 0, 5, -23, 172 },
			["Skrylur|pagle"] = { 0, 5, -23, 172 },
			["Bdx|raden"] = { 3, 0, 6, 166 },
			["Kelmight|pagle"] = { 1, 2, -10, 198 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 6 },
			["Pablosanchez|raden"] = { 0, 3, -34, 31 },
			["Poixon|pagle"] = { 1, 2, -10, 198 },
			["Branco|raden"] = { 2, 0, 7, 706 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 706 },
			["Simplebleeds|raden"] = { 1, 1, 16, 166 },
			["Soulreap|raden"] = { 0, 1, -6, 205 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 886 },
			["Roaches|raden"] = { 17, 22, -32, 991 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 788 },
			["Saintarmor|pagle"] = { 14, 11, 39, 1186 },
			["Jimcramer|raden"] = { 12, 11, -22, 798 },
			["Moneymay|pagle"] = { 9, 14, -21, 1254 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1248 },
			["Chotter|pagle"] = { 3, 16, -5, 886 },
			["Stattic|arugal-au"] = { 10, 9, -12, 870 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 706 },
			["Zuragoo|pagle"] = { 6, 12, 1, 921 },
			["Technique|raden"] = { 14, 3, 53, 1195 },
			["Cvs|raden"] = { 8, 6, 139, 1206 },
			["Musician|raden"] = { 8, 5, 26, 1001 },
			["Stealurgirl|raden"] = { 8, 5, 26, 1001 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 1034 },
			["Darkferocity|pagle"] = { 3, 9, 38, 1066 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 1097 },
			["Reckington|raden"] = { 10, 2, -30, 895 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 882 },
			["Atreyuz|galakras"] = { 7, 4, 34, 1138 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 1173 },
			["Codiplay|pagle"] = { 4, 6, 6, 1215 },
			["Damacus|raden"] = { 4, 5, -19, 1114 },
			["Qrux|pagle"] = { 4, 5, -19, 1113 },
			["Fatmanscoop|raden"] = { 7, 1, 26, 37 },
			["Flexismx|pagle"] = { 2, 6, -7, 421 },
			["Hifukface|raden"] = { 7, 1, 58, 42 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 886 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 706 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 421 },
			["Tomtwocox|raden"] = { 6, 2, 3, 371 },
			["Fingerplay|galakras"] = { 2, 5, -15, 1194 },
			["Mistyxo|raden"] = { 5, 2, -11, 1125 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1246 },
			["Sadarade|raden"] = { 6, 1, 49, 1041 },
			["Statticw|arugal-au"] = { 5, 2, 2, 855 },
			["Westjet|raden"] = { 4, 3, 74, 1125 },
			["Atiko|galakras"] = { 0, 5, -30, 1061 },
			["Cobrä|pagle"] = { 0, 5, -23, 172 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 1119 },
			["Reckology|raden"] = { 3, 2, -8, 1179 },
			["Skrylur|pagle"] = { 0, 5, -23, 172 },
			["Bdx|raden"] = { 4, 0, 17, 166 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 1133 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 1066 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1349 },
			["Glinna|raden"] = { 1, 2, -39, 1181 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 820 },
			["Kelmight|pagle"] = { 1, 2, -10, 198 },
			["Laranja|raden"] = { 0, 3, -28, 1246 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 6 },
			["Pablosanchez|raden"] = { 0, 3, -34, 31 },
			["Poixon|pagle"] = { 1, 2, -10, 198 },
			["Slumpfoo|raden"] = { 1, 2, 6, 820 },
			["Volcoom|pagle"] = { 0, 3, -20, 1333 },
			["Aisten|galakras"] = { 0, 2, -18, 1108 },
			["Branco|raden"] = { 2, 0, 7, 706 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1426 },
			["Nguyen|raden"] = { 2, 0, 19, 1426 },
			["Simplebleeds|raden"] = { 1, 1, 16, 166 },
			["Sombodee|pagle"] = { 0, 1, -4, 1246 },
			["Soulreap|raden"] = { 0, 1, -6, 205 },
		},
	},
}

