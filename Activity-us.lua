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
	built = 1797116389,
	builtText = "2026-12-12 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 5, 1, 17, 106 },
			["Hifukface|raden"] = { 5, 1, 40, 106 },
			["Cobrä|pagle"] = { 0, 5, -23, 112 },
			["Skrylur|pagle"] = { 0, 5, -23, 112 },
			["Bdx|raden"] = { 3, 0, 6, 106 },
			["Kelmight|pagle"] = { 1, 2, -10, 138 },
			["Poixon|pagle"] = { 1, 2, -10, 138 },
			["Simplebleeds|raden"] = { 1, 1, 16, 106 },
			["Soulreap|raden"] = { 0, 1, -6, 145 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Tomtwocox|raden"] = { 6, 2, 3, 311 },
			["Fatmanscoop|raden"] = { 5, 1, 17, 106 },
			["Hifukface|raden"] = { 5, 1, 40, 106 },
			["Cobrä|pagle"] = { 0, 5, -23, 112 },
			["Skrylur|pagle"] = { 0, 5, -23, 112 },
			["Bdx|raden"] = { 3, 0, 6, 106 },
			["Kelmight|pagle"] = { 1, 2, -10, 138 },
			["Poixon|pagle"] = { 1, 2, -10, 138 },
			["Simplebleeds|raden"] = { 1, 1, 16, 106 },
			["Soulreap|raden"] = { 0, 1, -6, 145 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 361 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 361 },
			["Tomtwocox|raden"] = { 6, 2, 3, 311 },
			["Fatmanscoop|raden"] = { 5, 1, 17, 106 },
			["Hifukface|raden"] = { 5, 1, 40, 106 },
			["Cobrä|pagle"] = { 0, 5, -23, 112 },
			["Skrylur|pagle"] = { 0, 5, -23, 112 },
			["Bdx|raden"] = { 3, 0, 6, 106 },
			["Kelmight|pagle"] = { 1, 2, -10, 138 },
			["Poixon|pagle"] = { 1, 2, -10, 138 },
			["Branco|raden"] = { 2, 0, 7, 646 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 646 },
			["Simplebleeds|raden"] = { 1, 1, 16, 106 },
			["Soulreap|raden"] = { 0, 1, -6, 145 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 826 },
			["Roaches|raden"] = { 17, 22, -32, 931 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 728 },
			["Saintarmor|pagle"] = { 14, 11, 39, 1126 },
			["Jimcramer|raden"] = { 12, 11, -22, 738 },
			["Moneymay|pagle"] = { 9, 14, -21, 1194 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1188 },
			["Chotter|pagle"] = { 3, 16, -5, 826 },
			["Stattic|arugal-au"] = { 10, 9, -12, 810 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 646 },
			["Zuragoo|pagle"] = { 6, 12, 1, 861 },
			["Technique|raden"] = { 14, 3, 53, 1135 },
			["Cvs|raden"] = { 8, 6, 139, 1146 },
			["Musician|raden"] = { 8, 5, 26, 941 },
			["Stealurgirl|raden"] = { 8, 5, 26, 941 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 974 },
			["Darkferocity|pagle"] = { 3, 9, 38, 1006 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 1037 },
			["Reckington|raden"] = { 10, 2, -30, 835 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 822 },
			["Atreyuz|galakras"] = { 7, 4, 34, 1078 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 1113 },
			["Codiplay|pagle"] = { 4, 6, 6, 1155 },
			["Damacus|raden"] = { 4, 5, -19, 1054 },
			["Glinna|raden"] = { 7, 2, -15, 1121 },
			["Qrux|pagle"] = { 4, 5, -19, 1053 },
			["Flexismx|pagle"] = { 2, 6, -7, 361 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 826 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 646 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 361 },
			["Tomtwocox|raden"] = { 6, 2, 3, 311 },
			["Fingerplay|galakras"] = { 2, 5, -15, 1134 },
			["Mistyxo|raden"] = { 5, 2, -11, 1065 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1186 },
			["Sadarade|raden"] = { 6, 1, 49, 981 },
			["Statticw|arugal-au"] = { 5, 2, 2, 795 },
			["Westjet|raden"] = { 4, 3, 74, 1065 },
			["Fatmanscoop|raden"] = { 5, 1, 17, 106 },
			["Hifukface|raden"] = { 5, 1, 40, 106 },
			["Atiko|galakras"] = { 0, 5, -30, 1001 },
			["Cobrä|pagle"] = { 0, 5, -23, 112 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 1059 },
			["Reckology|raden"] = { 3, 2, -8, 1119 },
			["Skrylur|pagle"] = { 0, 5, -23, 112 },
			["Bdx|raden"] = { 4, 0, 17, 106 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 1073 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 1006 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1289 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 760 },
			["Kelmight|pagle"] = { 1, 2, -10, 138 },
			["Laranja|raden"] = { 0, 3, -28, 1186 },
			["Poixon|pagle"] = { 1, 2, -10, 138 },
			["Slumpfoo|raden"] = { 1, 2, 6, 760 },
			["Volcoom|pagle"] = { 0, 3, -20, 1273 },
			["Aisten|galakras"] = { 0, 2, -18, 1048 },
			["Branco|raden"] = { 2, 0, 7, 646 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1366 },
			["Nguyen|raden"] = { 2, 0, 19, 1366 },
			["Simplebleeds|raden"] = { 1, 1, 16, 106 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1406 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1395 },
			["Sombodee|pagle"] = { 0, 1, -4, 1186 },
			["Soulreap|raden"] = { 0, 1, -6, 145 },
		},
	},
}

