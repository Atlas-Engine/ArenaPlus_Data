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
	built = 1797094788,
	builtText = "2026-12-12 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Branco|raden"] = { 2, 0, 7, 286 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 286 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 17, 19, -4, 571 },
			["Nebupeach|nazgrim"] = { 18, 15, 94, 368 },
			["Lunchmeat|nazgrim"] = { 12, 12, 75, 466 },
			["Jimcramer|raden"] = { 12, 11, -22, 378 },
			["Stattic|arugal-au"] = { 10, 9, -12, 450 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 286 },
			["Zuragoo|pagle"] = { 6, 12, 1, 501 },
			["Musician|raden"] = { 8, 5, 26, 581 },
			["Stealurgirl|raden"] = { 8, 5, 26, 581 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 614 },
			["Darkferocity|pagle"] = { 3, 9, 38, 646 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 677 },
			["Reckington|raden"] = { 10, 2, -30, 475 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 462 },
			["Atreyuz|galakras"] = { 7, 4, 34, 718 },
			["Chotter|pagle"] = { 2, 9, 8, 466 },
			["Damacus|raden"] = { 4, 5, -19, 694 },
			["Qrux|pagle"] = { 4, 5, -19, 693 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 466 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 286 },
			["Mistyxo|raden"] = { 5, 2, -11, 705 },
			["Sadarade|raden"] = { 6, 1, 49, 621 },
			["Statticw|arugal-au"] = { 5, 2, 2, 435 },
			["Westjet|raden"] = { 4, 3, 74, 705 },
			["Atiko|galakras"] = { 0, 5, -30, 641 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 699 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 713 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 646 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 400 },
			["Slumpfoo|raden"] = { 1, 2, 6, 400 },
			["Aisten|galakras"] = { 0, 2, -18, 688 },
			["Branco|raden"] = { 2, 0, 7, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 466 },
			["Roaches|raden"] = { 17, 22, -32, 571 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 368 },
			["Saintarmor|pagle"] = { 14, 11, 39, 766 },
			["Jimcramer|raden"] = { 12, 11, -22, 378 },
			["Moneymay|pagle"] = { 9, 14, -21, 834 },
			["Promiseland|immerseus"] = { 9, 14, 52, 828 },
			["Chotter|pagle"] = { 3, 16, -5, 466 },
			["Stattic|arugal-au"] = { 10, 9, -12, 450 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 286 },
			["Zuragoo|pagle"] = { 6, 12, 1, 501 },
			["Technique|raden"] = { 14, 3, 53, 775 },
			["Cvs|raden"] = { 8, 6, 139, 786 },
			["Musician|raden"] = { 8, 5, 26, 581 },
			["Stealurgirl|raden"] = { 8, 5, 26, 581 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 614 },
			["Darkferocity|pagle"] = { 3, 9, 38, 646 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 677 },
			["Reckington|raden"] = { 10, 2, -30, 475 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 462 },
			["Atreyuz|galakras"] = { 7, 4, 34, 718 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 753 },
			["Codiplay|pagle"] = { 4, 6, 6, 795 },
			["Damacus|raden"] = { 4, 5, -19, 694 },
			["Glinna|raden"] = { 7, 2, -15, 761 },
			["Qrux|pagle"] = { 4, 5, -19, 693 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 466 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 286 },
			["Fingerplay|galakras"] = { 2, 5, -15, 774 },
			["Mistyxo|raden"] = { 5, 2, -11, 705 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 826 },
			["Sadarade|raden"] = { 6, 1, 49, 621 },
			["Statticw|arugal-au"] = { 5, 2, 2, 435 },
			["Westjet|raden"] = { 4, 3, 74, 705 },
			["Atiko|galakras"] = { 0, 5, -30, 641 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 699 },
			["Reckology|raden"] = { 3, 2, -8, 759 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 713 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 646 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 929 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 400 },
			["Laranja|raden"] = { 0, 3, -28, 826 },
			["Slumpfoo|raden"] = { 1, 2, 6, 400 },
			["Volcoom|pagle"] = { 0, 3, -20, 913 },
			["Aisten|galakras"] = { 0, 2, -18, 688 },
			["Branco|raden"] = { 2, 0, 7, 286 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 1006 },
			["Nguyen|raden"] = { 2, 0, 19, 1006 },
			["Strikebike|pagle"] = { 2, 0, 44, 1276 },
			["Zappytits|galakras"] = { 2, 0, 21, 1259 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 1046 },
			["Bdx|raden"] = { 1, 0, 11, 826 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 1035 },
			["Sombodee|pagle"] = { 0, 1, -4, 826 },
		},
	},
}

