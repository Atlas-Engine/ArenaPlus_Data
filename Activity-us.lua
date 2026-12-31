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
	built = 1798743587,
	builtText = "2026-12-31 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hybridz|galakras"] = { 1, 1, 4, 226 },
			["Levai|pagle"] = { 1, 1, 17, 284 },
			["Lukesmash|raden"] = { 1, 0, 4, 326 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 332 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Alenaa|raden"] = { 21, 21, 891, 557 },
			["Dèèdaniels|lei-shen"] = { 20, 19, 42, 598 },
			["Zurrago|pagle"] = { 11, 19, 2, 496 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 573 },
			["Nebuboom|nazgrim"] = { 9, 5, 82, 586 },
			["Atreyuz|galakras"] = { 7, 4, 22, 592 },
			["Dankenbrew|lei-shen"] = { 7, 4, 22, 593 },
			["Champlock|raden"] = { 6, 3, 7, 595 },
			["Dat|raden"] = { 4, 5, 30, 649 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 572 },
			["Mistortea|pagle"] = { 4, 4, 24, 652 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 674 },
			["Doorsil|galakras"] = { 3, 4, -6, 704 },
			["Reggodan|pagle"] = { 1, 6, -13, 653 },
			["Zuragoo|pagle"] = { 1, 6, -49, 663 },
			["Atiko|galakras"] = { 4, 1, 30, 550 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 557 },
			["Teatable|raden"] = { 5, 0, 8, 677 },
			["Hybridz|galakras"] = { 2, 2, -13, 226 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 543 },
			["Levai|pagle"] = { 1, 1, 17, 284 },
			["Scarykitty|raden"] = { 2, 0, 14, 711 },
			["Whitewedding|raden"] = { 2, 0, 47, 711 },
			["Åuditore|raden"] = { 0, 1, -15, 711 },
			["Lukesmash|raden"] = { 1, 0, 4, 326 },
			["Piratepete|raden"] = { 0, 1, -14, 717 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 332 },
			["Someidiot|raden"] = { 0, 1, -6, 681 },
			["Soyinfelíz|raden"] = { 0, 1, -10, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 43, -38, 663 },
			["Dèèdaniels|lei-shen"] = { 26, 23, 59, 598 },
			["Zurrago|pagle"] = { 15, 31, -2, 496 },
			["Alenaa|raden"] = { 21, 21, 891, 557 },
			["Guttaww|raden"] = { 19, 10, 69, 788 },
			["Lunchmeat|nazgrim"] = { 8, 21, 24, 766 },
			["Atreyuz|galakras"] = { 15, 12, 33, 592 },
			["Dankenbrew|lei-shen"] = { 15, 12, 32, 593 },
			["Äñtòñçhígûrh|raden"] = { 23, 0, 80, 1030 },
			["Nebuboom|nazgrim"] = { 11, 12, 65, 586 },
			["Virtuoso|raden"] = { 23, 0, 80, 1030 },
			["Gigawimpx|raden"] = { 15, 6, 95, 895 },
			["Thebteam|pagle"] = { 16, 5, 203, 833 },
			["Djswaglordz|raden"] = { 15, 5, 124, 766 },
			["Hybridz|galakras"] = { 8, 10, -55, 226 },
			["Bubblebeach|pagle"] = { 5, 12, -22, 823 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 573 },
			["Tharealnerds|pagle"] = { 6, 8, 22, 901 },
			["Saintjuan|raden"] = { 5, 7, -10, 820 },
			["Atiko|galakras"] = { 7, 3, 46, 550 },
			["Questopresto|nazgrim"] = { 4, 6, -21, 766 },
			["Bullshööt|galakras"] = { 1, 8, -48, 1046 },
			["Champlock|raden"] = { 6, 3, 7, 595 },
			["Daddypompum|raden"] = { 8, 1, 52, 744 },
			["Dat|raden"] = { 4, 5, 30, 649 },
			["Mistortea|pagle"] = { 4, 5, 22, 652 },
			["Nebupeach|nazgrim"] = { 5, 4, 22, 790 },
			["Spongeboby|pagle"] = { 8, 1, 40, 742 },
			["Cconsequence|raden"] = { 8, 0, 45, 1197 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 572 },
			["Inmate|galakras"] = { 8, 0, 56, 1126 },
			["Jimmyjunya|raden"] = { 4, 4, 3, 782 },
			["Kazakuz|raden"] = { 3, 5, -13, 824 },
			["Likez|pagle"] = { 3, 5, 28, 901 },
			["Prettigood|raden"] = { 4, 4, 11, 783 },
			["Thaviks|raden"] = { 1, 7, -82, 864 },
			["Trapfiendx|raden"] = { 4, 4, 1, 766 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 674 },
			["Doorsil|galakras"] = { 3, 4, -6, 704 },
			["Mikaylaa|raden"] = { 3, 4, 1, 914 },
			["Mmoöppmmægee|raden"] = { 5, 2, -8, 800 },
			["Palalazy|pagle"] = { 1, 6, -28, 735 },
			["Reggodan|pagle"] = { 1, 6, -13, 653 },
			["Xatica|pagle"] = { 3, 4, 11, 913 },
			["Lavablob|pagle"] = { 4, 2, 48, 766 },
			["Miichael|pagle"] = { 3, 3, 1, 946 },
			["Murica|lei-shen"] = { 3, 3, 52, 822 },
			["Mwgødx|raden"] = { 3, 3, 0, 758 },
			["Soyinfelíz|raden"] = { 3, 3, -15, 586 },
			["Zheani|raden"] = { 4, 2, 14, 776 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 557 },
			["Iightz|raden"] = { 2, 3, -27, 821 },
			["Lockinfuhnga|galakras"] = { 3, 2, 27, 750 },
			["Meatballgun|lei-shen"] = { 3, 2, 46, 776 },
			["Nuzzles|raden"] = { 2, 3, 3, 766 },
			["Sadarade|raden"] = { 2, 3, 2, 766 },
			["Teatable|raden"] = { 5, 0, 8, 677 },
			["Volcoom|pagle"] = { 1, 4, -5, 950 },
			["Whitewedding|raden"] = { 4, 1, 86, 711 },
			["Arcticmunchy|grobbulus"] = { 1, 3, 21, 766 },
			["Segiya|grobbulus"] = { 1, 3, 21, 766 },
			["Chotter|pagle"] = { 0, 3, 0, 783 },
			["Artlight|nazgrim"] = { 0, 2, -19, 1209 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 543 },
			["Levai|pagle"] = { 1, 1, 17, 284 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 1306 },
			["Savvy|immerseus"] = { 0, 2, -25, 1126 },
			["Scarykitty|raden"] = { 2, 0, 14, 711 },
			["Tochinoshin|galakras"] = { 0, 2, -10, 1022 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1226 },
			["Acx|raden"] = { 1, 0, 3, 911 },
			["Åuditore|raden"] = { 0, 1, -15, 711 },
			["Lukesmash|raden"] = { 1, 0, 4, 326 },
			["Meatbolt|raden"] = { 1, 0, 10, 915 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 1222 },
			["Piratepete|raden"] = { 0, 1, -14, 717 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 332 },
			["Selfplay|raden"] = { 1, 0, 4, 911 },
			["Someidiot|raden"] = { 0, 1, -6, 681 },
			["Sponsorz|raden"] = { 1, 0, 10, 766 },
		},
	},
}

