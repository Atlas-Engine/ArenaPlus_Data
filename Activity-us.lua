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
	built = 1797109190,
	builtText = "2026-12-12 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Soulreap|raden"] = { 0, 1, -6, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Soulreap|raden"] = { 0, 1, -6, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 241 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 241 },
			["Tomtwocox|raden"] = { 6, 2, 3, 191 },
			["Soulreap|raden"] = { 0, 1, -6, 25 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 8, 11, -51, 618 },
			["Nebupeach|nazgrim"] = { 6, 10, -14, 608 },
			["Lunchmeat|nazgrim"] = { 6, 7, 8, 706 },
			["Ynweaver|nazgrim"] = { 8, 5, 47, 526 },
			["Reckington|raden"] = { 10, 2, -30, 715 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 702 },
			["Chotter|pagle"] = { 1, 7, 6, 706 },
			["Flexismx|pagle"] = { 2, 6, -7, 241 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 706 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 241 },
			["Tomtwocox|raden"] = { 6, 2, 3, 191 },
			["Stattic|arugal-au"] = { 4, 3, 14, 690 },
			["Juliuscaesar|pagle"] = { 3, 3, 66, 526 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 640 },
			["Slumpfoo|raden"] = { 1, 2, 6, 640 },
			["Branco|raden"] = { 2, 0, 7, 526 },
			["Soulreap|raden"] = { 0, 1, -6, 25 },
			["Statticw|arugal-au"] = { 0, 1, -12, 675 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 706 },
			["Roaches|raden"] = { 17, 22, -32, 811 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 608 },
			["Saintarmor|pagle"] = { 14, 11, 39, 1006 },
			["Jimcramer|raden"] = { 12, 11, -22, 618 },
			["Moneymay|pagle"] = { 9, 14, -21, 1074 },
			["Promiseland|immerseus"] = { 9, 14, 52, 1068 },
			["Chotter|pagle"] = { 3, 16, -5, 706 },
			["Stattic|arugal-au"] = { 10, 9, -12, 690 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 526 },
			["Zuragoo|pagle"] = { 6, 12, 1, 741 },
			["Technique|raden"] = { 14, 3, 53, 1015 },
			["Cvs|raden"] = { 8, 6, 139, 1026 },
			["Musician|raden"] = { 8, 5, 26, 821 },
			["Stealurgirl|raden"] = { 8, 5, 26, 821 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 854 },
			["Darkferocity|pagle"] = { 3, 9, 38, 886 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 917 },
			["Reckington|raden"] = { 10, 2, -30, 715 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 702 },
			["Atreyuz|galakras"] = { 7, 4, 34, 958 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 993 },
			["Codiplay|pagle"] = { 4, 6, 6, 1035 },
			["Damacus|raden"] = { 4, 5, -19, 934 },
			["Glinna|raden"] = { 7, 2, -15, 1001 },
			["Qrux|pagle"] = { 4, 5, -19, 933 },
			["Flexismx|pagle"] = { 2, 6, -7, 241 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 706 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 526 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 241 },
			["Tomtwocox|raden"] = { 6, 2, 3, 191 },
			["Fingerplay|galakras"] = { 2, 5, -15, 1014 },
			["Mistyxo|raden"] = { 5, 2, -11, 945 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 1066 },
			["Sadarade|raden"] = { 6, 1, 49, 861 },
			["Statticw|arugal-au"] = { 5, 2, 2, 675 },
			["Westjet|raden"] = { 4, 3, 74, 945 },
			["Atiko|galakras"] = { 0, 5, -30, 881 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 939 },
			["Reckology|raden"] = { 3, 2, -8, 999 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 953 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 886 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1169 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 640 },
			["Laranja|raden"] = { 0, 3, -28, 1066 },
			["Slumpfoo|raden"] = { 1, 2, 6, 640 },
			["Volcoom|pagle"] = { 0, 3, -20, 1153 },
			["Aisten|galakras"] = { 0, 2, -18, 928 },
			["Branco|raden"] = { 2, 0, 7, 526 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1246 },
			["Nguyen|raden"] = { 2, 0, 19, 1246 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1286 },
			["Bdx|raden"] = { 1, 0, 11, 1066 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1275 },
			["Sombodee|pagle"] = { 0, 1, -4, 1066 },
			["Soulreap|raden"] = { 0, 1, -6, 25 },
		},
	},
}

