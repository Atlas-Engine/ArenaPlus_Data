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
	built = 1796842793,
	builtText = "2026-12-09 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 8, 12, -64, 656 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 561 },
			["Reckology|raden"] = { 10, 8, -57, 561 },
			["Raijinkumax|pagle"] = { 5, 11, -65, 694 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 586 },
			["Slumplord|raden"] = { 7, 8, 38, 638 },
			["Roaçh|raden"] = { 8, 6, 71, 705 },
			["Spongethroby|pagle"] = { 8, 6, 115, 702 },
			["Statticw|arugal-au"] = { 10, 3, -9, 611 },
			["Lavablob|pagle"] = { 6, 5, 1, 696 },
			["Nebuboom|nazgrim"] = { 6, 5, -13, 696 },
			["Littman|raden"] = { 2, 7, 13, 718 },
			["Reckington|raden"] = { 7, 2, 7, 683 },
			["Xntrixxz|arugal-au"] = { 7, 2, 5, 683 },
			["Headchef|raden"] = { 3, 5, -12, 540 },
			["Isabellee|raden"] = { 2, 6, -52, 717 },
			["Nebubanana|raden"] = { 3, 5, -12, 528 },
			["Teatable|raden"] = { 6, 2, -14, 704 },
			["Jimcramer|raden"] = { 5, 0, 2, 446 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 657 },
			["Møønzx|galakras"] = { 3, 0, 9, 586 },
			["Codiplay|pagle"] = { 0, 1, -8, 586 },
			["Mòónfirebeam|raden"] = { 0, 1, -10, 586 },
			["Poolzyo|raden"] = { 1, 0, 10, 699 },
			["Røach|raden"] = { 1, 0, 16, 697 },
			["Slumpbucks|raden"] = { 0, 1, -6, 624 },
			["Verdex|raden"] = { 0, 1, -14, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Teatable|raden"] = { 20, 9, -104, 704 },
			["Reckington|raden"] = { 17, 7, 16, 683 },
			["Xntrixxz|arugal-au"] = { 17, 7, 10, 683 },
			["Arator|nazgrim"] = { 18, 5, 210, 1092 },
			["Nebuboom|nazgrim"] = { 11, 12, 7, 696 },
			["Regd|nazgrim"] = { 18, 5, 186, 1091 },
			["Guanyîn|raden"] = { 9, 13, -67, 656 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 561 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 694 },
			["Reckology|raden"] = { 10, 8, -57, 561 },
			["Roaçh|raden"] = { 9, 7, 87, 705 },
			["Spongethroby|pagle"] = { 9, 7, 137, 702 },
			["Drzynphd|raden"] = { 11, 4, -36, 859 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 586 },
			["Slumplord|raden"] = { 7, 8, 38, 638 },
			["Sashastorm|pagle"] = { 2, 12, -48, 1025 },
			["Slumpbucks|raden"] = { 5, 8, 4, 624 },
			["Statticw|arugal-au"] = { 10, 3, -9, 611 },
			["Gelonad|raden"] = { 6, 6, 22, 899 },
			["Pablosanchez|raden"] = { 6, 6, 16, 899 },
			["Isabellee|raden"] = { 3, 8, -33, 717 },
			["Lavablob|pagle"] = { 6, 5, 1, 696 },
			["Møønzx|galakras"] = { 8, 3, 3, 586 },
			["Ohmsnothing|galakras"] = { 8, 2, 94, 989 },
			["Daburghcuz|pagle"] = { 4, 5, -63, 965 },
			["Killstrike|immerseus"] = { 4, 5, -26, 965 },
			["Liopleurodon|nazgrim"] = { 4, 5, -1, 1032 },
			["Littman|raden"] = { 2, 7, 13, 718 },
			["Tharealnerds|pagle"] = { 4, 5, 70, 1026 },
			["Aisten|galakras"] = { 2, 6, 5, 819 },
			["Headchef|raden"] = { 3, 5, -12, 540 },
			["Icarryhim|galakras"] = { 2, 6, -4, 817 },
			["Møonxz|raden"] = { 7, 1, 34, 1042 },
			["Nebubanana|raden"] = { 3, 5, -12, 528 },
			["Tamerak|raden"] = { 3, 5, 15, 795 },
			["Jimcramer|raden"] = { 7, 0, 10, 446 },
			["Lepson|nazgrim"] = { 4, 3, -6, 1217 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 586 },
			["Atreyuz|galakras"] = { 4, 2, 19, 946 },
			["Dankenbrew|lei-shen"] = { 4, 2, 19, 946 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 795 },
			["Creamx|raden"] = { 2, 3, -18, 869 },
			["Jung|immerseus"] = { 2, 3, 27, 1186 },
			["Volcoom|pagle"] = { 2, 3, -13, 1000 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 657 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 766 },
			["Strikebike|pagle"] = { 1, 3, 23, 935 },
			["Champlock|raden"] = { 2, 1, 3, 954 },
			["Roaches|raden"] = { 3, 0, 7, 1237 },
			["Survivorzx|raden"] = { 2, 1, -2, 1126 },
			["Theweave|raden"] = { 2, 1, -8, 954 },
			["Chrisffs|pagle"] = { 1, 1, 11, 946 },
			["Delvina|raden"] = { 1, 1, -5, 1015 },
			["Drogon|immerseus"] = { 1, 1, 4, 952 },
			["Gogo|raden"] = { 2, 0, 31, 958 },
			["Gooseus|pagle"] = { 1, 1, 0, 1249 },
			["Killa|immerseus"] = { 0, 2, -18, 936 },
			["Nvxl|pagle"] = { 1, 1, -11, 1076 },
			["Sheerwill|pagle"] = { 2, 0, 7, 1280 },
			["Xatica|pagle"] = { 1, 1, 7, 1076 },
			["Xatyka|pagle"] = { 1, 1, -4, 1054 },
			["Xièxiè|raden"] = { 1, 1, 22, 785 },
			["Acee|immerseus"] = { 0, 1, -3, 946 },
			["Codiplay|pagle"] = { 0, 1, -8, 586 },
			["Hoo|raden"] = { 0, 1, -2, 946 },
			["Killshot|immerseus"] = { 1, 0, 11, 898 },
			["Poolzyo|raden"] = { 1, 0, 10, 699 },
			["Røach|raden"] = { 1, 0, 16, 697 },
			["Savvy|immerseus"] = { 0, 1, 0, 923 },
			["Topstockron|immerseus"] = { 0, 1, 0, 991 },
			["Verdex|raden"] = { 0, 1, -14, 586 },
		},
	},
}

