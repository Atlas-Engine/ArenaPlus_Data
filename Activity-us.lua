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
	built = 1797127193,
	builtText = "2026-12-12 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Vseraphim|immerseus"] = { 8, 2, 46, 1 },
			["Cvs|raden"] = { 4, 0, 60, 2 },
			["Hairyarms|raden"] = { 4, 0, 41, 33 },
			["Jujubeanz|raden"] = { 0, 2, -21, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vseraphim|immerseus"] = { 8, 2, 46, 1 },
			["Cohenx|pagle"] = { 1, 4, -12, 84 },
			["Tytlefight|pagle"] = { 1, 4, -12, 84 },
			["Cvs|raden"] = { 4, 0, 60, 2 },
			["Hairyarms|raden"] = { 4, 0, 41, 33 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 126 },
			["Pablosanchez|raden"] = { 0, 3, -34, 151 },
			["Strikebike|pagle"] = { 1, 2, 21, 123 },
			["Fatmanscoop|raden"] = { 2, 0, 9, 157 },
			["Hifukface|raden"] = { 2, 0, 18, 163 },
			["Jujubeanz|raden"] = { 0, 2, -21, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vseraphim|immerseus"] = { 8, 2, 46, 1 },
			["Fatmanscoop|raden"] = { 7, 1, 26, 157 },
			["Hifukface|raden"] = { 7, 1, 58, 163 },
			["Cobrä|pagle"] = { 0, 5, -23, 292 },
			["Cohenx|pagle"] = { 1, 4, -12, 84 },
			["Skrylur|pagle"] = { 0, 5, -23, 292 },
			["Tytlefight|pagle"] = { 1, 4, -12, 84 },
			["Cvs|raden"] = { 4, 0, 60, 2 },
			["Hairyarms|raden"] = { 4, 0, 41, 33 },
			["Bdx|raden"] = { 3, 0, 6, 286 },
			["Kelmight|pagle"] = { 1, 2, -10, 318 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 126 },
			["Pablosanchez|raden"] = { 0, 3, -34, 151 },
			["Poixon|pagle"] = { 1, 2, -10, 318 },
			["Strikebike|pagle"] = { 1, 2, 21, 123 },
			["Jujubeanz|raden"] = { 0, 2, -21, 46 },
			["Simplebleeds|raden"] = { 1, 1, 16, 286 },
			["Soulreap|raden"] = { 0, 1, -6, 325 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vseraphim|immerseus"] = { 8, 2, 46, 1 },
			["Fatmanscoop|raden"] = { 7, 1, 26, 157 },
			["Flexismx|pagle"] = { 2, 6, -7, 541 },
			["Hifukface|raden"] = { 7, 1, 58, 163 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 541 },
			["Tomtwocox|raden"] = { 6, 2, 3, 491 },
			["Cobrä|pagle"] = { 0, 5, -23, 292 },
			["Cohenx|pagle"] = { 1, 4, -12, 84 },
			["Skrylur|pagle"] = { 0, 5, -23, 292 },
			["Tytlefight|pagle"] = { 1, 4, -12, 84 },
			["Cvs|raden"] = { 4, 0, 60, 2 },
			["Hairyarms|raden"] = { 4, 0, 41, 33 },
			["Bdx|raden"] = { 3, 0, 6, 286 },
			["Kelmight|pagle"] = { 1, 2, -10, 318 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 126 },
			["Pablosanchez|raden"] = { 0, 3, -34, 151 },
			["Poixon|pagle"] = { 1, 2, -10, 318 },
			["Strikebike|pagle"] = { 1, 2, 21, 123 },
			["Jujubeanz|raden"] = { 0, 2, -21, 46 },
			["Simplebleeds|raden"] = { 1, 1, 16, 286 },
			["Soulreap|raden"] = { 0, 1, -6, 325 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 1006 },
			["Roaches|raden"] = { 17, 22, -32, 1111 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 908 },
			["Saintarmor|pagle"] = { 14, 11, 39, 1306 },
			["Jimcramer|raden"] = { 12, 11, -22, 918 },
			["Moneymay|pagle"] = { 9, 14, -21, 1374 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1368 },
			["Chotter|pagle"] = { 3, 16, -5, 1006 },
			["Stattic|arugal-au"] = { 10, 9, -12, 990 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 826 },
			["Zuragoo|pagle"] = { 6, 12, 1, 1041 },
			["Technique|raden"] = { 14, 3, 53, 1315 },
			["Cvs|raden"] = { 10, 6, 160, 2 },
			["Musician|raden"] = { 8, 5, 26, 1121 },
			["Stealurgirl|raden"] = { 8, 5, 26, 1121 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 1154 },
			["Darkferocity|pagle"] = { 3, 9, 38, 1186 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 1217 },
			["Reckington|raden"] = { 10, 2, -30, 1015 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 1002 },
			["Atreyuz|galakras"] = { 7, 4, 34, 1258 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 1293 },
			["Codiplay|pagle"] = { 4, 6, 6, 1335 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1 },
			["Damacus|raden"] = { 4, 5, -19, 1234 },
			["Qrux|pagle"] = { 4, 5, -19, 1233 },
			["Fatmanscoop|raden"] = { 7, 1, 26, 157 },
			["Flexismx|pagle"] = { 2, 6, -7, 541 },
			["Hifukface|raden"] = { 7, 1, 58, 163 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 1006 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 826 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 541 },
			["Tomtwocox|raden"] = { 6, 2, 3, 491 },
			["Fingerplay|galakras"] = { 2, 5, -15, 1314 },
			["Mistyxo|raden"] = { 5, 2, -11, 1245 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1366 },
			["Sadarade|raden"] = { 6, 1, 49, 1161 },
			["Statticw|arugal-au"] = { 5, 2, 2, 975 },
			["Westjet|raden"] = { 4, 3, 74, 1245 },
			["Atiko|galakras"] = { 0, 5, -30, 1181 },
			["Cobrä|pagle"] = { 0, 5, -23, 292 },
			["Cohenx|pagle"] = { 1, 4, -12, 84 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 1239 },
			["Reckology|raden"] = { 3, 2, -8, 1299 },
			["Skrylur|pagle"] = { 0, 5, -23, 292 },
			["Tytlefight|pagle"] = { 1, 4, -12, 84 },
			["Bdx|raden"] = { 4, 0, 17, 286 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 1253 },
			["Hairyarms|raden"] = { 4, 0, 41, 33 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 1186 },
			["Glinna|raden"] = { 1, 2, -39, 1301 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 940 },
			["Kelmight|pagle"] = { 1, 2, -10, 318 },
			["Laranja|raden"] = { 0, 3, -28, 1366 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 126 },
			["Pablosanchez|raden"] = { 0, 3, -34, 151 },
			["Poixon|pagle"] = { 1, 2, -10, 318 },
			["Slumpfoo|raden"] = { 1, 2, 6, 940 },
			["Strikebike|pagle"] = { 1, 2, 21, 123 },
			["Aisten|galakras"] = { 0, 2, -18, 1228 },
			["Branco|raden"] = { 2, 0, 7, 826 },
			["Jujubeanz|raden"] = { 0, 2, -21, 46 },
			["Simplebleeds|raden"] = { 1, 1, 16, 286 },
			["Sombodee|pagle"] = { 0, 1, -4, 1366 },
			["Soulreap|raden"] = { 0, 1, -6, 325 },
		},
	},
}

