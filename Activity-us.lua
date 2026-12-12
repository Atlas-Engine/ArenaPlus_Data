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
	built = 1797083987,
	builtText = "2026-12-12 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Branco|raden"] = { 2, 0, 7, 106 },
			["Juliuscaesar|pagle"] = { 0, 2, 0, 106 },
			["Ynweaver|nazgrim"] = { 1, 0, 11, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 8, 11, -51, 198 },
			["Nebupeach|nazgrim"] = { 6, 10, -14, 188 },
			["Zuragoo|pagle"] = { 6, 8, 14, 321 },
			["Lunchmeat|nazgrim"] = { 6, 7, 8, 286 },
			["Ynweaver|nazgrim"] = { 8, 5, 47, 106 },
			["Reckington|raden"] = { 10, 2, -30, 295 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 282 },
			["Chotter|pagle"] = { 1, 7, 6, 286 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 286 },
			["Stattic|arugal-au"] = { 4, 3, 14, 270 },
			["Juliuscaesar|pagle"] = { 3, 3, 66, 106 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 220 },
			["Slumpfoo|raden"] = { 1, 2, 6, 220 },
			["Branco|raden"] = { 2, 0, 7, 106 },
			["Statticw|arugal-au"] = { 0, 1, -12, 255 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 286 },
			["Roaches|raden"] = { 17, 22, -32, 391 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 188 },
			["Saintarmor|pagle"] = { 14, 11, 39, 586 },
			["Jimcramer|raden"] = { 12, 11, -22, 198 },
			["Moneymay|pagle"] = { 9, 14, -21, 654 },
			["Promiseland|immerseus"] = { 9, 14, 52, 648 },
			["Chotter|pagle"] = { 3, 16, -5, 286 },
			["Stattic|arugal-au"] = { 10, 9, -12, 270 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 106 },
			["Zuragoo|pagle"] = { 6, 12, 1, 321 },
			["Technique|raden"] = { 14, 3, 53, 595 },
			["Musician|raden"] = { 8, 5, 26, 401 },
			["Stealurgirl|raden"] = { 8, 5, 26, 401 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 434 },
			["Cvs|raden"] = { 6, 6, 100, 606 },
			["Darkferocity|pagle"] = { 3, 9, 38, 466 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 497 },
			["Reckington|raden"] = { 10, 2, -30, 295 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 282 },
			["Atreyuz|galakras"] = { 7, 4, 34, 538 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 573 },
			["Codiplay|pagle"] = { 4, 6, 6, 615 },
			["Damacus|raden"] = { 4, 5, -19, 514 },
			["Qrux|pagle"] = { 4, 5, -19, 513 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 286 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 106 },
			["Fingerplay|galakras"] = { 2, 5, -15, 594 },
			["Mistyxo|raden"] = { 5, 2, -11, 525 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 646 },
			["Sadarade|raden"] = { 6, 1, 49, 441 },
			["Statticw|arugal-au"] = { 5, 2, 2, 255 },
			["Westjet|raden"] = { 4, 3, 74, 525 },
			["Atiko|galakras"] = { 0, 5, -30, 461 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 519 },
			["Reckology|raden"] = { 3, 2, -8, 579 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 533 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 466 },
			["Glinna|raden"] = { 1, 2, -39, 581 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 220 },
			["Laranja|raden"] = { 0, 3, -28, 646 },
			["Slumpfoo|raden"] = { 1, 2, 6, 220 },
			["Aisten|galakras"] = { 0, 2, -18, 508 },
			["Branco|raden"] = { 2, 0, 7, 106 },
			["Bdx|raden"] = { 1, 0, 11, 646 },
			["Sombodee|pagle"] = { 0, 1, -4, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 20, 23, 89, 286 },
			["Roaches|raden"] = { 17, 22, -32, 391 },
			["Nebupeach|nazgrim"] = { 19, 15, 106, 188 },
			["Saintarmor|pagle"] = { 14, 11, 39, 586 },
			["Jimcramer|raden"] = { 12, 11, -22, 198 },
			["Moneymay|pagle"] = { 9, 14, -21, 654 },
			["Promiseland|immerseus"] = { 9, 14, 52, 648 },
			["Chotter|pagle"] = { 3, 16, -5, 286 },
			["Stattic|arugal-au"] = { 10, 9, -12, 270 },
			["Ynweaver|nazgrim"] = { 10, 9, 9, 106 },
			["Zuragoo|pagle"] = { 6, 12, 1, 321 },
			["Technique|raden"] = { 14, 3, 53, 595 },
			["Cvs|raden"] = { 8, 6, 139, 606 },
			["Musician|raden"] = { 8, 5, 26, 401 },
			["Stealurgirl|raden"] = { 8, 5, 26, 401 },
			["Xntrixxs|arugal-au"] = { 10, 3, -8, 434 },
			["Darkferocity|pagle"] = { 3, 9, 38, 466 },
			["Oneeightsèvn|pagle"] = { 3, 9, -20, 497 },
			["Reckington|raden"] = { 10, 2, -30, 295 },
			["Xntrixxz|arugal-au"] = { 10, 2, -30, 282 },
			["Atreyuz|galakras"] = { 7, 4, 34, 538 },
			["Dankenbrew|lei-shen"] = { 7, 4, 34, 573 },
			["Codiplay|pagle"] = { 4, 6, 6, 615 },
			["Damacus|raden"] = { 4, 5, -19, 514 },
			["Glinna|raden"] = { 7, 2, -15, 581 },
			["Qrux|pagle"] = { 4, 5, -19, 513 },
			["Holidayhamii|pagle"] = { 1, 7, -11, 286 },
			["Juliuscaesar|pagle"] = { 5, 3, 113, 106 },
			["Fingerplay|galakras"] = { 2, 5, -15, 594 },
			["Mistyxo|raden"] = { 5, 2, -11, 525 },
			["Mmoöppmmægee|raden"] = { 6, 1, 16, 646 },
			["Sadarade|raden"] = { 6, 1, 49, 441 },
			["Statticw|arugal-au"] = { 5, 2, 2, 255 },
			["Westjet|raden"] = { 4, 3, 74, 525 },
			["Atiko|galakras"] = { 0, 5, -30, 461 },
			["Mòónfirebeam|raden"] = { 2, 3, -5, 519 },
			["Reckology|raden"] = { 3, 2, -8, 579 },
			["Dankenstein|lei-shen"] = { 2, 2, 15, 533 },
			["Ohmsnothing|galakras"] = { 1, 3, 10, 466 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 749 },
			["Gymsharkbadi|arugal-au"] = { 1, 2, 0, 220 },
			["Laranja|raden"] = { 0, 3, -28, 646 },
			["Slumpfoo|raden"] = { 1, 2, 6, 220 },
			["Volcoom|pagle"] = { 0, 3, -20, 733 },
			["Aisten|galakras"] = { 0, 2, -18, 508 },
			["Branco|raden"] = { 2, 0, 7, 106 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 826 },
			["Nguyen|raden"] = { 2, 0, 19, 826 },
			["Strikebike|pagle"] = { 2, 0, 44, 1096 },
			["Zappytits|galakras"] = { 2, 0, 21, 1079 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 866 },
			["Bdx|raden"] = { 1, 0, 11, 646 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 855 },
			["Sombodee|pagle"] = { 0, 1, -4, 646 },
		},
	},
}

