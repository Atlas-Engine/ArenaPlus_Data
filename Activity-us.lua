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
	built = 1797101988,
	builtText = "2026-12-12 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 121 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 121 },
			["Tomtwocox|raden"] = { 6, 2, 3, 71 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 121 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 121 },
			["Tomtwocox|raden"] = { 6, 2, 3, 71 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 8, 11, -51, 498 },
			["Nebupeach|nazgrim"] = { 8, 11, -6, 488 },
			["Zuragoo|pagle"] = { 6, 8, 14, 621 },
			["Lunchmeat|nazgrim"] = { 6, 7, 8, 586 },
			["Stattic|arugal-au"] = { 8, 5, 34, 570 },
			["Ynweaver|nazgrim"] = { 8, 5, 47, 406 },
			["Reckington|raden"] = { 10, 2, -30, 595 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 582 },
			["Roaches|raden"] = { 4, 6, -2, 691 },
			["Musician|raden"] = { 5, 4, -12, 701 },
			["Stealurgirl|raden"] = { 5, 4, -12, 701 },
			["Chotter|pagle"] = { 1, 7, 6, 586 },
			["Flexismx|pagle"] = { 2, 6, -7, 121 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 586 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 121 },
			["Tomtwocox|raden"] = { 6, 2, 3, 71 },
			["Juliuscaesar|pagle"] = { 3, 3, 66, 406 },
			["Statticw|arugal-au"] = { 3, 2, -11, 555 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 520 },
			["Slumpfoo|raden"] = { 1, 2, 6, 520 },
			["Branco|raden"] = { 2, 0, 7, 406 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 586 },
			["Roaches|raden"] = { 17, 22, -32, 691 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 488 },
			["Saintarmor|pagle"] = { 14, 11, 39, 886 },
			["Jimcramer|raden"] = { 12, 11, -22, 498 },
			["Moneymay|pagle"] = { 9, 14, -21, 954 },
			["Promiseland|immerseus"] = { 9, 14, 52, 948 },
			["Chotter|pagle"] = { 3, 16, -5, 586 },
			["Stattic|arugal-au"] = { 10, 9, -12, 570 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 406 },
			["Zuragoo|pagle"] = { 6, 12, 1, 621 },
			["Technique|raden"] = { 14, 3, 53, 895 },
			["Cvs|raden"] = { 8, 6, 139, 906 },
			["Musician|raden"] = { 8, 5, 26, 701 },
			["Stealurgirl|raden"] = { 8, 5, 26, 701 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 734 },
			["Darkferocity|pagle"] = { 3, 9, 38, 766 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 797 },
			["Reckington|raden"] = { 10, 2, -30, 595 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 582 },
			["Atreyuz|galakras"] = { 7, 4, 34, 838 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 873 },
			["Codiplay|pagle"] = { 4, 6, 6, 915 },
			["Damacus|raden"] = { 4, 5, -19, 814 },
			["Glinna|raden"] = { 7, 2, -15, 881 },
			["Qrux|pagle"] = { 4, 5, -19, 813 },
			["Flexismx|pagle"] = { 2, 6, -7, 121 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 586 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 406 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 121 },
			["Tomtwocox|raden"] = { 6, 2, 3, 71 },
			["Fingerplay|galakras"] = { 2, 5, -15, 894 },
			["Mistyxo|raden"] = { 5, 2, -11, 825 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 946 },
			["Sadarade|raden"] = { 6, 1, 49, 741 },
			["Statticw|arugal-au"] = { 5, 2, 2, 555 },
			["Westjet|raden"] = { 4, 3, 74, 825 },
			["Atiko|galakras"] = { 0, 5, -30, 761 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 819 },
			["Reckology|raden"] = { 3, 2, -8, 879 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 833 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 766 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 1049 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 520 },
			["Laranja|raden"] = { 0, 3, -28, 946 },
			["Slumpfoo|raden"] = { 1, 2, 6, 520 },
			["Volcoom|pagle"] = { 0, 3, -20, 1033 },
			["Aisten|galakras"] = { 0, 2, -18, 808 },
			["Branco|raden"] = { 2, 0, 7, 406 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1126 },
			["Nguyen|raden"] = { 2, 0, 19, 1126 },
			["Strikebike|pagle"] = { 2, 0, 44, 1396 },
			["Zappytits|galakras"] = { 2, 0, 21, 1379 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1166 },
			["Bdx|raden"] = { 1, 0, 11, 946 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1155 },
			["Sombodee|pagle"] = { 0, 1, -4, 946 },
		},
	},
}

