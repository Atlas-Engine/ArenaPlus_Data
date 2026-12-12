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
	built = 1797098393,
	builtText = "2026-12-12 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Tomtwocox|raden"] = { 6, 2, 3, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 61 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 61 },
			["Tomtwocox|raden"] = { 6, 2, 3, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Flexismx|pagle"] = { 2, 6, -7, 61 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 61 },
			["Tomtwocox|raden"] = { 6, 2, 3, 11 },
			["Branco|raden"] = { 2, 0, 7, 346 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 346 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 17, 19, -4, 631 },
			["Nebupeach|nazgrim"] = { 18, 15, 94, 428 },
			["Lunchmeat|nazgrim"] = { 12, 12, 75, 526 },
			["Jimcramer|raden"] = { 12, 11, -22, 438 },
			["Stattic|arugal-au"] = { 10, 9, -12, 510 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 346 },
			["Zuragoo|pagle"] = { 6, 12, 1, 561 },
			["Musician|raden"] = { 8, 5, 26, 641 },
			["Stealurgirl|raden"] = { 8, 5, 26, 641 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 674 },
			["Darkferocity|pagle"] = { 3, 9, 38, 706 },
			["Reckington|raden"] = { 10, 2, -30, 535 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 522 },
			["Chotter|pagle"] = { 1, 7, 6, 526 },
			["Flexismx|pagle"] = { 2, 6, -7, 61 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 526 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 346 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 61 },
			["Tomtwocox|raden"] = { 6, 2, 3, 11 },
			["Sadarade|raden"] = { 6, 1, 49, 681 },
			["Atiko|galakras"] = { 0, 5, -30, 701 },
			["Statticw|arugal-au"] = { 3, 2, -11, 495 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 706 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 460 },
			["Slumpfoo|raden"] = { 1, 2, 6, 460 },
			["Branco|raden"] = { 2, 0, 7, 346 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 526 },
			["Roaches|raden"] = { 17, 22, -32, 631 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 428 },
			["Saintarmor|pagle"] = { 14, 11, 39, 826 },
			["Jimcramer|raden"] = { 12, 11, -22, 438 },
			["Moneymay|pagle"] = { 9, 14, -21, 894 },
			["Promiseland|immerseus"] = { 9, 14, 52, 888 },
			["Chotter|pagle"] = { 3, 16, -5, 526 },
			["Stattic|arugal-au"] = { 10, 9, -12, 510 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 346 },
			["Zuragoo|pagle"] = { 6, 12, 1, 561 },
			["Technique|raden"] = { 14, 3, 53, 835 },
			["Cvs|raden"] = { 8, 6, 139, 846 },
			["Musician|raden"] = { 8, 5, 26, 641 },
			["Stealurgirl|raden"] = { 8, 5, 26, 641 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 674 },
			["Darkferocity|pagle"] = { 3, 9, 38, 706 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 737 },
			["Reckington|raden"] = { 10, 2, -30, 535 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 522 },
			["Atreyuz|galakras"] = { 7, 4, 34, 778 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 813 },
			["Codiplay|pagle"] = { 4, 6, 6, 855 },
			["Damacus|raden"] = { 4, 5, -19, 754 },
			["Glinna|raden"] = { 7, 2, -15, 821 },
			["Qrux|pagle"] = { 4, 5, -19, 753 },
			["Flexismx|pagle"] = { 2, 6, -7, 61 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 526 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 346 },
			["Tharealnerds|pagle"] = { 2, 6, -2, 61 },
			["Tomtwocox|raden"] = { 6, 2, 3, 11 },
			["Fingerplay|galakras"] = { 2, 5, -15, 834 },
			["Mistyxo|raden"] = { 5, 2, -11, 765 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 886 },
			["Sadarade|raden"] = { 6, 1, 49, 681 },
			["Statticw|arugal-au"] = { 5, 2, 2, 495 },
			["Westjet|raden"] = { 4, 3, 74, 765 },
			["Atiko|galakras"] = { 0, 5, -30, 701 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 759 },
			["Reckology|raden"] = { 3, 2, -8, 819 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 773 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 706 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 989 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 460 },
			["Laranja|raden"] = { 0, 3, -28, 886 },
			["Slumpfoo|raden"] = { 1, 2, 6, 460 },
			["Volcoom|pagle"] = { 0, 3, -20, 973 },
			["Aisten|galakras"] = { 0, 2, -18, 748 },
			["Branco|raden"] = { 2, 0, 7, 346 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1066 },
			["Nguyen|raden"] = { 2, 0, 19, 1066 },
			["Strikebike|pagle"] = { 2, 0, 44, 1336 },
			["Zappytits|galakras"] = { 2, 0, 21, 1319 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1106 },
			["Bdx|raden"] = { 1, 0, 11, 886 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1095 },
			["Sombodee|pagle"] = { 0, 1, -4, 886 },
		},
	},
}

