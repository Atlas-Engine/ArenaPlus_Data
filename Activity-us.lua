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
	built = 1797105587,
	builtText = "2026-12-12 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Tomtwocox|raden"] = { 6, 2, 3, 131 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 181 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 181 },
			["Tomtwocox|raden"] = { 6, 2, 3, 131 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 8, 11, -51, 558 },
			["Nebupeach|nazgrim"] = { 6, 10, -14, 548 },
			["Zuragoo|pagle"] = { 6, 8, 14, 681 },
			["Lunchmeat|nazgrim"] = { 6, 7, 8, 646 },
			["Ynweaver|nazgrim"] = { 8, 5, 47, 466 },
			["Reckington|raden"] = { 10, 2, -30, 655 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 642 },
			["Chotter|pagle"] = { 1, 7, 6, 646 },
			["Flexismx|pagle"] = { 2, 6, -7, 181 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 646 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 181 },
			["Tomtwocox|raden"] = { 6, 2, 3, 131 },
			["Stattic|arugal-au"] = { 4, 3, 14, 630 },
			["Juliuscaesar|pagle"] = { 3, 3, 66, 466 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 580 },
			["Slumpfoo|raden"] = { 1, 2, 6, 580 },
			["Branco|raden"] = { 2, 0, 7, 466 },
			["Statticw|arugal-au"] = { 0, 1, -12, 615 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 646 },
			["Roaches|raden"] = { 17, 22, -32, 751 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 548 },
			["Saintarmor|pagle"] = { 14, 11, 39, 946 },
			["Jimcramer|raden"] = { 12, 11, -22, 558 },
			["Moneymay|pagle"] = { 9, 14, -21, 1014 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1008 },
			["Chotter|pagle"] = { 3, 16, -5, 646 },
			["Stattic|arugal-au"] = { 10, 9, -12, 630 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 466 },
			["Zuragoo|pagle"] = { 6, 12, 1, 681 },
			["Technique|raden"] = { 14, 3, 53, 955 },
			["Cvs|raden"] = { 8, 6, 139, 966 },
			["Musician|raden"] = { 8, 5, 26, 761 },
			["Stealurgirl|raden"] = { 8, 5, 26, 761 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 794 },
			["Darkferocity|pagle"] = { 3, 9, 38, 826 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 857 },
			["Reckington|raden"] = { 10, 2, -30, 655 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 642 },
			["Atreyuz|galakras"] = { 7, 4, 34, 898 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 933 },
			["Codiplay|pagle"] = { 4, 6, 6, 975 },
			["Damacus|raden"] = { 4, 5, -19, 874 },
			["Glinna|raden"] = { 7, 2, -15, 941 },
			["Qrux|pagle"] = { 4, 5, -19, 873 },
			["Flexismx|pagle"] = { 2, 6, -7, 181 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 646 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 466 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 181 },
			["Tomtwocox|raden"] = { 6, 2, 3, 131 },
			["Fingerplay|galakras"] = { 2, 5, -15, 954 },
			["Mistyxo|raden"] = { 5, 2, -11, 885 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1006 },
			["Sadarade|raden"] = { 6, 1, 49, 801 },
			["Statticw|arugal-au"] = { 5, 2, 2, 615 },
			["Westjet|raden"] = { 4, 3, 74, 885 },
			["Atiko|galakras"] = { 0, 5, -30, 821 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 879 },
			["Reckology|raden"] = { 3, 2, -8, 939 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 893 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 826 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1109 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 580 },
			["Laranja|raden"] = { 0, 3, -28, 1006 },
			["Slumpfoo|raden"] = { 1, 2, 6, 580 },
			["Volcoom|pagle"] = { 0, 3, -20, 1093 },
			["Aisten|galakras"] = { 0, 2, -18, 868 },
			["Branco|raden"] = { 2, 0, 7, 466 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1186 },
			["Nguyen|raden"] = { 2, 0, 19, 1186 },
			["Zappytits|galakras"] = { 2, 0, 21, 1439 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1226 },
			["Bdx|raden"] = { 1, 0, 11, 1006 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1215 },
			["Sombodee|pagle"] = { 0, 1, -4, 1006 },
		},
	},
}

