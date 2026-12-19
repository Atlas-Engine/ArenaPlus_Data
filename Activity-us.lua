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
	built = 1797699588,
	builtText = "2026-12-19 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 495 },
			["Ginnette|raden"] = { 12, 15, 25, 604 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 568 },
			["Dat|raden"] = { 7, 19, -5, 479 },
			["Arianagrànde|raden"] = { 12, 12, 168, 567 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 562 },
			["Blinnker|pagle"] = { 16, 6, -7, 666 },
			["Pzychoze|lei-shen"] = { 12, 6, 81, 646 },
			["Slumpfoo|raden"] = { 8, 7, -3, 536 },
			["Atreyuz|galakras"] = { 8, 6, 22, 646 },
			["Dankenbrew|lei-shen"] = { 8, 6, 22, 677 },
			["Echodotx|raden"] = { 6, 8, 21, 577 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 707 },
			["Jumpercablez|raden"] = { 5, 8, 19, 506 },
			["Dohrow|pagle"] = { 6, 6, 31, 711 },
			["Phöoba|pagle"] = { 6, 6, 13, 712 },
			["Statticw|arugal-au"] = { 3, 6, -53, 495 },
			["Deadlifta|pagle"] = { 4, 4, 13, 696 },
			["Firegegg|pagle"] = { 0, 8, -37, 569 },
			["Forbes|pagle"] = { 7, 1, 55, 567 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 466 },
			["Promiseland|immerseus"] = { 0, 8, -94, 570 },
			["Bigdkslams|raden"] = { 5, 2, 12, 536 },
			["Boofed|raden"] = { 6, 1, -4, 558 },
			["Cconsequence|raden"] = { 2, 5, -26, 493 },
			["Fingrplay|raden"] = { 4, 3, 71, 673 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 466 },
			["Atiko|galakras"] = { 3, 3, -8, 625 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 633 },
			["Lvl|raden"] = { 6, 0, 27, 490 },
			["Onepiecem|pagle"] = { 2, 4, 24, 466 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 668 },
			["Euspy|raden"] = { 3, 0, 30, 466 },
			["Kushgodx|raden"] = { 3, 0, 20, 501 },
			["Mekimeij|raden"] = { 2, 1, 5, 633 },
			["Nilio|raden"] = { 2, 1, 26, 658 },
			["Riptdy|raden"] = { 3, 0, 28, 502 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 466 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 646 },
			["Gamßezee|raden"] = { 2, 0, 9, 543 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 495 },
			["Ginnette|raden"] = { 12, 15, 25, 604 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 568 },
			["Dat|raden"] = { 7, 19, -5, 479 },
			["Arianagrànde|raden"] = { 12, 12, 168, 567 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 562 },
			["Blinnker|pagle"] = { 16, 6, -7, 666 },
			["Atreyuz|galakras"] = { 9, 11, 5, 646 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 677 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 646 },
			["Cconsequence|raden"] = { 7, 8, -32, 493 },
			["Slumpfoo|raden"] = { 8, 7, -3, 536 },
			["Echodotx|raden"] = { 6, 8, 21, 577 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 707 },
			["Jumpercablez|raden"] = { 5, 8, 19, 506 },
			["Dohrow|pagle"] = { 6, 6, 31, 711 },
			["Phöoba|pagle"] = { 6, 6, 13, 712 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 466 },
			["Statticw|arugal-au"] = { 3, 6, -53, 495 },
			["Deadlifta|pagle"] = { 4, 4, 13, 696 },
			["Firegegg|pagle"] = { 0, 8, -37, 569 },
			["Forbes|pagle"] = { 7, 1, 55, 567 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 776 },
			["Plum|raden"] = { 5, 3, 35, 776 },
			["Promiseland|immerseus"] = { 0, 8, -94, 570 },
			["Bigdkslams|raden"] = { 5, 2, 12, 536 },
			["Boofed|raden"] = { 6, 1, -4, 558 },
			["Fingrplay|raden"] = { 4, 3, 71, 673 },
			["Livekirkly|raden"] = { 4, 3, 27, 914 },
			["Nerdster|pagle"] = { 4, 3, 22, 804 },
			["Nurfmedk|raden"] = { 5, 2, -15, 811 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 466 },
			["Reckology|raden"] = { 5, 2, -13, 811 },
			["Strikebike|pagle"] = { 4, 3, 80, 804 },
			["Atiko|galakras"] = { 3, 3, -8, 625 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 633 },
			["Laddersavior|pagle"] = { 4, 2, -1, 928 },
			["Lvl|raden"] = { 6, 0, 27, 490 },
			["Onepiecem|pagle"] = { 2, 4, 24, 466 },
			["Damacus|raden"] = { 5, 0, 23, 731 },
			["Qrux|pagle"] = { 5, 0, 23, 729 },
			["Blankisa|raden"] = { 1, 3, -14, 1170 },
			["Nikotina|galakras"] = { 1, 3, -7, 1178 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 668 },
			["Codiplay|pagle"] = { 2, 1, 8, 806 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1141 },
			["Euspy|raden"] = { 3, 0, 30, 466 },
			["Kushgodx|raden"] = { 3, 0, 20, 501 },
			["Mekimeij|raden"] = { 2, 1, 5, 633 },
			["Nilio|raden"] = { 2, 1, 26, 658 },
			["Reckington|raden"] = { 3, 0, 10, 777 },
			["Riptdy|raden"] = { 3, 0, 28, 502 },
			["Savvy|immerseus"] = { 3, 0, 15, 898 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 466 },
			["Tortaslayer|raden"] = { 3, 0, 10, 777 },
			["Zappytits|galakras"] = { 3, 0, 25, 1151 },
			["Boltboy|raden"] = { 2, 0, 9, 959 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 646 },
			["Gamßezee|raden"] = { 2, 0, 9, 543 },
			["Innoofirgize|raden"] = { 2, 0, 6, 897 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 730 },
		},
	},
}

