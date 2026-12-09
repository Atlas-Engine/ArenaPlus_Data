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
	built = 1796846396,
	builtText = "2026-12-09 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Euspy|raden"] = { 1, 0, 20, 30 },
			["Pablosanchez|raden"] = { 0, 1, -3, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Euspy|raden"] = { 1, 0, 20, 30 },
			["Pablosanchez|raden"] = { 0, 1, -3, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Euspy|raden"] = { 1, 0, 20, 30 },
			["Pablosanchez|raden"] = { 0, 1, -3, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 8, 12, -64, 716 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 621 },
			["Reckology|raden"] = { 10, 8, -57, 621 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 646 },
			["Slumplord|raden"] = { 7, 8, 38, 698 },
			["Statticw|arugal-au"] = { 10, 3, -9, 671 },
			["Headchef|raden"] = { 3, 5, -12, 600 },
			["Nebubanana|raden"] = { 3, 5, -12, 588 },
			["Jimcramer|raden"] = { 5, 0, 2, 506 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 717 },
			["Møønzx|galakras"] = { 3, 0, 9, 646 },
			["Codiplay|pagle"] = { 0, 1, -8, 646 },
			["Euspy|raden"] = { 1, 0, 20, 30 },
			["Mòónfirebeam|raden"] = { 0, 1, -10, 646 },
			["Pablosanchez|raden"] = { 0, 1, -3, 46 },
			["Slumpbucks|raden"] = { 0, 1, -6, 684 },
			["Verdex|raden"] = { 0, 1, -14, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Teatable|raden"] = { 20, 9, -104, 764 },
			["Reckington|raden"] = { 17, 7, 16, 743 },
			["Xntrixxz|arugal-au"] = { 17, 7, 10, 743 },
			["Arator|nazgrim"] = { 18, 5, 210, 1152 },
			["Nebuboom|nazgrim"] = { 11, 12, 7, 756 },
			["Regd|nazgrim"] = { 18, 5, 186, 1151 },
			["Guanyîn|raden"] = { 9, 13, -67, 716 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 621 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 754 },
			["Reckology|raden"] = { 10, 8, -57, 621 },
			["Roaçh|raden"] = { 9, 7, 87, 765 },
			["Spongethroby|pagle"] = { 9, 7, 137, 762 },
			["Drzynphd|raden"] = { 11, 4, -36, 919 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 646 },
			["Slumplord|raden"] = { 7, 8, 38, 698 },
			["Sashastorm|pagle"] = { 2, 12, -48, 1085 },
			["Pablosanchez|raden"] = { 6, 7, 13, 46 },
			["Slumpbucks|raden"] = { 5, 8, 4, 684 },
			["Statticw|arugal-au"] = { 10, 3, -9, 671 },
			["Gelonad|raden"] = { 6, 6, 22, 959 },
			["Isabellee|raden"] = { 3, 8, -33, 777 },
			["Lavablob|pagle"] = { 6, 5, 1, 756 },
			["Møønzx|galakras"] = { 8, 3, 3, 646 },
			["Ohmsnothing|galakras"] = { 8, 2, 94, 1049 },
			["Daburghcuz|pagle"] = { 4, 5, -63, 1025 },
			["Killstrike|immerseus"] = { 4, 5, -26, 1025 },
			["Liopleurodon|nazgrim"] = { 4, 5, -1, 1092 },
			["Littman|raden"] = { 2, 7, 13, 778 },
			["Tharealnerds|pagle"] = { 4, 5, 70, 1086 },
			["Aisten|galakras"] = { 2, 6, 5, 879 },
			["Headchef|raden"] = { 3, 5, -12, 600 },
			["Icarryhim|galakras"] = { 2, 6, -4, 877 },
			["Møonxz|raden"] = { 7, 1, 34, 1102 },
			["Nebubanana|raden"] = { 3, 5, -12, 588 },
			["Tamerak|raden"] = { 3, 5, 15, 855 },
			["Jimcramer|raden"] = { 7, 0, 10, 506 },
			["Lepson|nazgrim"] = { 4, 3, -6, 1277 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 646 },
			["Atreyuz|galakras"] = { 4, 2, 19, 1006 },
			["Dankenbrew|lei-shen"] = { 4, 2, 19, 1006 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 855 },
			["Creamx|raden"] = { 2, 3, -18, 929 },
			["Jung|immerseus"] = { 2, 3, 27, 1246 },
			["Volcoom|pagle"] = { 2, 3, -13, 1060 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 717 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 826 },
			["Strikebike|pagle"] = { 1, 3, 23, 995 },
			["Champlock|raden"] = { 2, 1, 3, 1014 },
			["Roaches|raden"] = { 3, 0, 7, 1297 },
			["Survivorzx|raden"] = { 2, 1, -2, 1186 },
			["Theweave|raden"] = { 2, 1, -8, 1014 },
			["Chrisffs|pagle"] = { 1, 1, 11, 1006 },
			["Delvina|raden"] = { 1, 1, -5, 1075 },
			["Drogon|immerseus"] = { 1, 1, 4, 1012 },
			["Gogo|raden"] = { 2, 0, 31, 1018 },
			["Gooseus|pagle"] = { 1, 1, 0, 1309 },
			["Killa|immerseus"] = { 0, 2, -18, 997 },
			["Nvxl|pagle"] = { 1, 1, -11, 1136 },
			["Sheerwill|pagle"] = { 2, 0, 7, 1341 },
			["Xatica|pagle"] = { 1, 1, 7, 1136 },
			["Xatyka|pagle"] = { 1, 1, -4, 1114 },
			["Xièxiè|raden"] = { 1, 1, 22, 846 },
			["Acee|immerseus"] = { 0, 1, -3, 1006 },
			["Codiplay|pagle"] = { 0, 1, -8, 646 },
			["Euspy|raden"] = { 1, 0, 20, 30 },
			["Hoo|raden"] = { 0, 1, -2, 1006 },
			["Killshot|immerseus"] = { 1, 0, 11, 958 },
			["Poolzyo|raden"] = { 1, 0, 10, 759 },
			["Røach|raden"] = { 1, 0, 16, 757 },
			["Savvy|immerseus"] = { 0, 1, 0, 983 },
			["Topstockron|immerseus"] = { 0, 1, 0, 1051 },
			["Verdex|raden"] = { 0, 1, -14, 646 },
		},
	},
}

