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
	built = 1797091189,
	builtText = "2026-12-12 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 3, 3, -17, 318 },
			["Nebupeach|nazgrim"] = { 3, 3, -1, 308 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 340 },
			["Slumpfoo|raden"] = { 1, 2, 6, 340 },
			["Branco|raden"] = { 2, 0, 7, 226 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 226 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 17, 19, -4, 511 },
			["Nebupeach|nazgrim"] = { 18, 15, 94, 308 },
			["Lunchmeat|nazgrim"] = { 12, 12, 75, 406 },
			["Jimcramer|raden"] = { 12, 11, -22, 318 },
			["Stattic|arugal-au"] = { 10, 9, -12, 390 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 226 },
			["Zuragoo|pagle"] = { 6, 12, 1, 441 },
			["Musician|raden"] = { 8, 5, 26, 521 },
			["Stealurgirl|raden"] = { 8, 5, 26, 521 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 554 },
			["Darkferocity|pagle"] = { 3, 9, 38, 586 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 617 },
			["Reckington|raden"] = { 10, 2, -30, 415 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 402 },
			["Atreyuz|galakras"] = { 7, 4, 34, 658 },
			["Chotter|pagle"] = { 2, 9, 8, 406 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 693 },
			["Saintarmor|pagle"] = { 6, 5, 28, 706 },
			["Damacus|raden"] = { 4, 5, -19, 634 },
			["Qrux|pagle"] = { 4, 5, -19, 633 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 406 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 226 },
			["Mistyxo|raden"] = { 5, 2, -11, 645 },
			["Sadarade|raden"] = { 6, 1, 49, 561 },
			["Statticw|arugal-au"] = { 5, 2, 2, 375 },
			["Westjet|raden"] = { 4, 3, 74, 645 },
			["Atiko|galakras"] = { 0, 5, -30, 581 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 639 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 653 },
			["Fingerplay|galakras"] = { 0, 4, -33, 714 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 586 },
			["Reckology|raden"] = { 2, 2, -15, 699 },
			["Glinna|raden"] = { 1, 2, -39, 701 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 340 },
			["Slumpfoo|raden"] = { 1, 2, 6, 340 },
			["Technique|raden"] = { 2, 1, 2, 715 },
			["Aisten|galakras"] = { 0, 2, -18, 628 },
			["Branco|raden"] = { 2, 0, 7, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 406 },
			["Roaches|raden"] = { 17, 22, -32, 511 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 308 },
			["Saintarmor|pagle"] = { 14, 11, 39, 706 },
			["Jimcramer|raden"] = { 12, 11, -22, 318 },
			["Moneymay|pagle"] = { 9, 14, -21, 774 },
			["Promiseland|immerseus"] = { 9, 14, 52, 768 },
			["Chotter|pagle"] = { 3, 16, -5, 406 },
			["Stattic|arugal-au"] = { 10, 9, -12, 390 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 226 },
			["Zuragoo|pagle"] = { 6, 12, 1, 441 },
			["Technique|raden"] = { 14, 3, 53, 715 },
			["Cvs|raden"] = { 8, 6, 139, 726 },
			["Musician|raden"] = { 8, 5, 26, 521 },
			["Stealurgirl|raden"] = { 8, 5, 26, 521 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 554 },
			["Darkferocity|pagle"] = { 3, 9, 38, 586 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 617 },
			["Reckington|raden"] = { 10, 2, -30, 415 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 402 },
			["Atreyuz|galakras"] = { 7, 4, 34, 658 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 693 },
			["Codiplay|pagle"] = { 4, 6, 6, 735 },
			["Damacus|raden"] = { 4, 5, -19, 634 },
			["Glinna|raden"] = { 7, 2, -15, 701 },
			["Qrux|pagle"] = { 4, 5, -19, 633 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 406 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 226 },
			["Fingerplay|galakras"] = { 2, 5, -15, 714 },
			["Mistyxo|raden"] = { 5, 2, -11, 645 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 766 },
			["Sadarade|raden"] = { 6, 1, 49, 561 },
			["Statticw|arugal-au"] = { 5, 2, 2, 375 },
			["Westjet|raden"] = { 4, 3, 74, 645 },
			["Atiko|galakras"] = { 0, 5, -30, 581 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 639 },
			["Reckology|raden"] = { 3, 2, -8, 699 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 653 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 586 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 869 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 340 },
			["Laranja|raden"] = { 0, 3, -28, 766 },
			["Slumpfoo|raden"] = { 1, 2, 6, 340 },
			["Volcoom|pagle"] = { 0, 3, -20, 853 },
			["Aisten|galakras"] = { 0, 2, -18, 628 },
			["Branco|raden"] = { 2, 0, 7, 226 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 946 },
			["Nguyen|raden"] = { 2, 0, 19, 946 },
			["Strikebike|pagle"] = { 2, 0, 44, 1216 },
			["Zappytits|galakras"] = { 2, 0, 21, 1199 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 986 },
			["Bdx|raden"] = { 1, 0, 11, 766 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 975 },
			["Sombodee|pagle"] = { 0, 1, -4, 766 },
		},
	},
}

