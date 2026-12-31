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
	built = 1798747186,
	builtText = "2026-12-31 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hybridz|galakras"] = { 1, 1, 4, 286 },
			["Levai|pagle"] = { 1, 1, 17, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Alenaa|raden"] = { 21, 21, 891, 617 },
			["Dèèdaniels|lei-shen"] = { 20, 19, 42, 658 },
			["Zurrago|pagle"] = { 7, 14, -9, 556 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 633 },
			["Nebuboom|nazgrim"] = { 9, 5, 82, 646 },
			["Atreyuz|galakras"] = { 7, 4, 22, 652 },
			["Dankenbrew|lei-shen"] = { 7, 4, 22, 653 },
			["Champlock|raden"] = { 6, 3, 7, 655 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 632 },
			["Mistortea|pagle"] = { 4, 4, 24, 712 },
			["Reggodan|pagle"] = { 1, 6, -13, 713 },
			["Atiko|galakras"] = { 4, 1, 30, 610 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 617 },
			["Dat|raden"] = { 2, 3, 8, 709 },
			["Hybridz|galakras"] = { 2, 2, -13, 286 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 603 },
			["Levai|pagle"] = { 1, 1, 17, 344 },
			["Lukesmash|raden"] = { 1, 0, 4, 386 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 392 },
			["Soyinfelíz|raden"] = { 0, 1, -10, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 43, -38, 723 },
			["Dèèdaniels|lei-shen"] = { 26, 23, 59, 658 },
			["Zurrago|pagle"] = { 15, 31, -2, 556 },
			["Alenaa|raden"] = { 21, 21, 891, 617 },
			["Guttaww|raden"] = { 19, 10, 69, 848 },
			["Lunchmeat|nazgrim"] = { 8, 21, 24, 826 },
			["Atreyuz|galakras"] = { 15, 12, 33, 652 },
			["Dankenbrew|lei-shen"] = { 15, 12, 32, 653 },
			["Äñtòñçhígûrh|raden"] = { 23, 0, 80, 1090 },
			["Nebuboom|nazgrim"] = { 11, 12, 65, 646 },
			["Virtuoso|raden"] = { 23, 0, 80, 1090 },
			["Gigawimpx|raden"] = { 15, 6, 95, 955 },
			["Thebteam|pagle"] = { 16, 5, 203, 893 },
			["Djswaglordz|raden"] = { 15, 5, 124, 826 },
			["Hybridz|galakras"] = { 8, 10, -55, 286 },
			["Bubblebeach|pagle"] = { 5, 12, -22, 883 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 633 },
			["Tharealnerds|pagle"] = { 6, 8, 22, 961 },
			["Saintjuan|raden"] = { 5, 7, -10, 880 },
			["Atiko|galakras"] = { 7, 3, 46, 610 },
			["Questopresto|nazgrim"] = { 4, 6, -21, 826 },
			["Bullshööt|galakras"] = { 1, 8, -48, 1106 },
			["Champlock|raden"] = { 6, 3, 7, 655 },
			["Daddypompum|raden"] = { 8, 1, 52, 804 },
			["Dat|raden"] = { 4, 5, 30, 709 },
			["Mistortea|pagle"] = { 4, 5, 22, 712 },
			["Nebupeach|nazgrim"] = { 5, 4, 22, 850 },
			["Spongeboby|pagle"] = { 8, 1, 40, 802 },
			["Cconsequence|raden"] = { 8, 0, 45, 1257 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 632 },
			["Inmate|galakras"] = { 8, 0, 56, 1186 },
			["Jimmyjunya|raden"] = { 4, 4, 3, 842 },
			["Kazakuz|raden"] = { 3, 5, -13, 884 },
			["Likez|pagle"] = { 3, 5, 28, 961 },
			["Prettigood|raden"] = { 4, 4, 11, 843 },
			["Thaviks|raden"] = { 1, 7, -82, 924 },
			["Trapfiendx|raden"] = { 4, 4, 1, 826 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 734 },
			["Doorsil|galakras"] = { 3, 4, -6, 764 },
			["Mikaylaa|raden"] = { 3, 4, 1, 974 },
			["Mmoöppmmægee|raden"] = { 5, 2, -8, 860 },
			["Palalazy|pagle"] = { 1, 6, -28, 795 },
			["Reggodan|pagle"] = { 1, 6, -13, 713 },
			["Xatica|pagle"] = { 3, 4, 11, 973 },
			["Lavablob|pagle"] = { 4, 2, 48, 826 },
			["Miichael|pagle"] = { 3, 3, 1, 1006 },
			["Murica|lei-shen"] = { 3, 3, 52, 882 },
			["Mwgødx|raden"] = { 3, 3, 0, 818 },
			["Soyinfelíz|raden"] = { 3, 3, -15, 646 },
			["Zheani|raden"] = { 4, 2, 14, 836 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 617 },
			["Iightz|raden"] = { 2, 3, -27, 881 },
			["Lockinfuhnga|galakras"] = { 3, 2, 27, 810 },
			["Meatballgun|lei-shen"] = { 3, 2, 46, 836 },
			["Nuzzles|raden"] = { 2, 3, 3, 826 },
			["Sadarade|raden"] = { 2, 3, 2, 826 },
			["Teatable|raden"] = { 5, 0, 8, 737 },
			["Volcoom|pagle"] = { 1, 4, -5, 1010 },
			["Whitewedding|raden"] = { 4, 1, 86, 771 },
			["Arcticmunchy|grobbulus"] = { 1, 3, 21, 826 },
			["Segiya|grobbulus"] = { 1, 3, 21, 826 },
			["Chotter|pagle"] = { 0, 3, 0, 843 },
			["Artlight|nazgrim"] = { 0, 2, -19, 1269 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 603 },
			["Levai|pagle"] = { 1, 1, 17, 344 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 1366 },
			["Savvy|immerseus"] = { 0, 2, -25, 1186 },
			["Scarykitty|raden"] = { 2, 0, 14, 771 },
			["Tochinoshin|galakras"] = { 0, 2, -10, 1082 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1286 },
			["Acx|raden"] = { 1, 0, 3, 971 },
			["Åuditore|raden"] = { 0, 1, -15, 771 },
			["Lukesmash|raden"] = { 1, 0, 4, 386 },
			["Meatbolt|raden"] = { 1, 0, 10, 975 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 1282 },
			["Piratepete|raden"] = { 0, 1, -14, 777 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 392 },
			["Selfplay|raden"] = { 1, 0, 4, 971 },
			["Someidiot|raden"] = { 0, 1, -6, 741 },
			["Sponsorz|raden"] = { 1, 0, 10, 826 },
		},
	},
}

