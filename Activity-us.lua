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
	built = 1797087592,
	builtText = "2026-12-12 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Branco|raden"] = { 2, 0, 7, 166 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 166 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 8, 11, -51, 258 },
			["Nebupeach|nazgrim"] = { 6, 10, -14, 248 },
			["Lunchmeat|nazgrim"] = { 6, 7, 8, 346 },
			["Ynweaver|nazgrim"] = { 8, 5, 47, 166 },
			["Reckington|raden"] = { 10, 2, -30, 355 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 342 },
			["Chotter|pagle"] = { 1, 7, 6, 346 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 346 },
			["Stattic|arugal-au"] = { 4, 3, 14, 330 },
			["Juliuscaesar|pagle"] = { 3, 3, 66, 166 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 280 },
			["Slumpfoo|raden"] = { 1, 2, 6, 280 },
			["Branco|raden"] = { 2, 0, 7, 166 },
			["Statticw|arugal-au"] = { 0, 1, -12, 315 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 346 },
			["Roaches|raden"] = { 17, 22, -32, 451 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 248 },
			["Saintarmor|pagle"] = { 14, 11, 39, 646 },
			["Jimcramer|raden"] = { 12, 11, -22, 258 },
			["Moneymay|pagle"] = { 9, 14, -21, 714 },
			["Chotter|pagle"] = { 3, 16, -5, 346 },
			["Stattic|arugal-au"] = { 10, 9, -12, 330 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 166 },
			["Zuragoo|pagle"] = { 6, 12, 1, 381 },
			["Technique|raden"] = { 14, 3, 53, 655 },
			["Musician|raden"] = { 8, 5, 26, 461 },
			["Stealurgirl|raden"] = { 8, 5, 26, 461 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 494 },
			["Darkferocity|pagle"] = { 3, 9, 38, 526 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 557 },
			["Reckington|raden"] = { 10, 2, -30, 355 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 342 },
			["Atreyuz|galakras"] = { 7, 4, 34, 598 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 633 },
			["Codiplay|pagle"] = { 4, 6, 6, 675 },
			["Damacus|raden"] = { 4, 5, -19, 574 },
			["Qrux|pagle"] = { 4, 5, -19, 573 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 346 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 166 },
			["Promiseland|immerseus"] = { 4, 4, 18, 708 },
			["Fingerplay|galakras"] = { 2, 5, -15, 654 },
			["Mistyxo|raden"] = { 5, 2, -11, 585 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 706 },
			["Sadarade|raden"] = { 6, 1, 49, 501 },
			["Statticw|arugal-au"] = { 5, 2, 2, 315 },
			["Westjet|raden"] = { 4, 3, 74, 585 },
			["Atiko|galakras"] = { 0, 5, -30, 521 },
			["Cvs|raden"] = { 2, 3, 38, 666 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 579 },
			["Reckology|raden"] = { 3, 2, -8, 639 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 593 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 526 },
			["Glinna|raden"] = { 1, 2, -39, 641 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 280 },
			["Laranja|raden"] = { 0, 3, -28, 706 },
			["Slumpfoo|raden"] = { 1, 2, 6, 280 },
			["Aisten|galakras"] = { 0, 2, -18, 568 },
			["Branco|raden"] = { 2, 0, 7, 166 },
			["Bdx|raden"] = { 1, 0, 11, 706 },
			["Sombodee|pagle"] = { 0, 1, -4, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 346 },
			["Roaches|raden"] = { 17, 22, -32, 451 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 248 },
			["Saintarmor|pagle"] = { 14, 11, 39, 646 },
			["Jimcramer|raden"] = { 12, 11, -22, 258 },
			["Moneymay|pagle"] = { 9, 14, -21, 714 },
			["Promiseland|immerseus"] = { 9, 14, 52, 708 },
			["Chotter|pagle"] = { 3, 16, -5, 346 },
			["Stattic|arugal-au"] = { 10, 9, -12, 330 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 166 },
			["Zuragoo|pagle"] = { 6, 12, 1, 381 },
			["Technique|raden"] = { 14, 3, 53, 655 },
			["Cvs|raden"] = { 8, 6, 139, 666 },
			["Musician|raden"] = { 8, 5, 26, 461 },
			["Stealurgirl|raden"] = { 8, 5, 26, 461 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 494 },
			["Darkferocity|pagle"] = { 3, 9, 38, 526 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 557 },
			["Reckington|raden"] = { 10, 2, -30, 355 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 342 },
			["Atreyuz|galakras"] = { 7, 4, 34, 598 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 633 },
			["Codiplay|pagle"] = { 4, 6, 6, 675 },
			["Damacus|raden"] = { 4, 5, -19, 574 },
			["Glinna|raden"] = { 7, 2, -15, 641 },
			["Qrux|pagle"] = { 4, 5, -19, 573 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 346 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 166 },
			["Fingerplay|galakras"] = { 2, 5, -15, 654 },
			["Mistyxo|raden"] = { 5, 2, -11, 585 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 706 },
			["Sadarade|raden"] = { 6, 1, 49, 501 },
			["Statticw|arugal-au"] = { 5, 2, 2, 315 },
			["Westjet|raden"] = { 4, 3, 74, 585 },
			["Atiko|galakras"] = { 0, 5, -30, 521 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 579 },
			["Reckology|raden"] = { 3, 2, -8, 639 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 593 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 526 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 809 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 280 },
			["Laranja|raden"] = { 0, 3, -28, 706 },
			["Slumpfoo|raden"] = { 1, 2, 6, 280 },
			["Volcoom|pagle"] = { 0, 3, -20, 793 },
			["Aisten|galakras"] = { 0, 2, -18, 568 },
			["Branco|raden"] = { 2, 0, 7, 166 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 886 },
			["Nguyen|raden"] = { 2, 0, 19, 886 },
			["Strikebike|pagle"] = { 2, 0, 44, 1156 },
			["Zappytits|galakras"] = { 2, 0, 21, 1139 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 926 },
			["Bdx|raden"] = { 1, 0, 11, 706 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 915 },
			["Sombodee|pagle"] = { 0, 1, -4, 706 },
		},
	},
}

