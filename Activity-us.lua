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
	built = 1796835588,
	builtText = "2026-12-09 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 5, 0, 2, 326 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 9, 13, -67, 536 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 441 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 574 },
			["Reckology|raden"] = { 10, 8, -57, 441 },
			["Xntrixxz|arugal-au"] = { 14, 4, 27, 563 },
			["Roaçh|raden"] = { 9, 7, 87, 584 },
			["Spongethroby|pagle"] = { 9, 7, 137, 582 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 466 },
			["Reckington|raden"] = { 11, 4, -2, 563 },
			["Slumplord|raden"] = { 7, 8, 38, 518 },
			["Teatable|raden"] = { 9, 5, -52, 584 },
			["Statticw|arugal-au"] = { 10, 3, -9, 491 },
			["Isabellee|raden"] = { 3, 8, -33, 597 },
			["Lavablob|pagle"] = { 6, 5, 1, 576 },
			["Nebuboom|nazgrim"] = { 6, 5, -13, 576 },
			["Littman|raden"] = { 2, 7, 13, 598 },
			["Aisten|galakras"] = { 2, 6, 5, 699 },
			["Headchef|raden"] = { 3, 5, -12, 420 },
			["Icarryhim|galakras"] = { 2, 6, -4, 697 },
			["Nebubanana|raden"] = { 3, 5, -12, 408 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 675 },
			["Jimcramer|raden"] = { 5, 0, 2, 326 },
			["Tamerak|raden"] = { 2, 3, 8, 675 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 537 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 646 },
			["Møønzx|galakras"] = { 3, 0, 9, 466 },
			["Mòónfirebeam|raden"] = { 1, 1, -7, 466 },
			["Xièxiè|raden"] = { 1, 1, 22, 665 },
			["Codiplay|pagle"] = { 0, 1, -8, 466 },
			["Poolzyo|raden"] = { 1, 0, 10, 579 },
			["Røach|raden"] = { 1, 0, 16, 577 },
			["Slumpbucks|raden"] = { 0, 1, -6, 504 },
			["Verdex|raden"] = { 0, 1, -14, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Teatable|raden"] = { 20, 9, -104, 584 },
			["Reckington|raden"] = { 17, 7, 16, 563 },
			["Xntrixxz|arugal-au"] = { 17, 7, 10, 563 },
			["Arator|nazgrim"] = { 18, 5, 210, 972 },
			["Nebuboom|nazgrim"] = { 11, 12, 7, 576 },
			["Regd|nazgrim"] = { 18, 5, 186, 971 },
			["Guanyîn|raden"] = { 9, 13, -67, 536 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 441 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 574 },
			["Reckology|raden"] = { 10, 8, -57, 441 },
			["Roaçh|raden"] = { 9, 7, 87, 584 },
			["Spongethroby|pagle"] = { 9, 7, 137, 582 },
			["Drzynphd|raden"] = { 11, 4, -36, 739 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 466 },
			["Slumplord|raden"] = { 7, 8, 38, 518 },
			["Sashastorm|pagle"] = { 2, 12, -48, 905 },
			["Slumpbucks|raden"] = { 5, 8, 4, 504 },
			["Statticw|arugal-au"] = { 10, 3, -9, 491 },
			["Gelonad|raden"] = { 6, 6, 22, 779 },
			["Pablosanchez|raden"] = { 6, 6, 16, 779 },
			["Isabellee|raden"] = { 3, 8, -33, 597 },
			["Lavablob|pagle"] = { 6, 5, 1, 576 },
			["Møønzx|galakras"] = { 8, 3, 3, 466 },
			["Ohmsnothing|galakras"] = { 8, 2, 94, 869 },
			["Daburghcuz|pagle"] = { 4, 5, -63, 845 },
			["Killstrike|immerseus"] = { 4, 5, -26, 845 },
			["Liopleurodon|nazgrim"] = { 4, 5, -1, 912 },
			["Littman|raden"] = { 2, 7, 13, 598 },
			["Tharealnerds|pagle"] = { 4, 5, 70, 906 },
			["Aisten|galakras"] = { 2, 6, 5, 699 },
			["Headchef|raden"] = { 3, 5, -12, 420 },
			["Icarryhim|galakras"] = { 2, 6, -4, 697 },
			["Møonxz|raden"] = { 7, 1, 34, 922 },
			["Nebubanana|raden"] = { 3, 5, -12, 408 },
			["Tamerak|raden"] = { 3, 5, 15, 675 },
			["Jimcramer|raden"] = { 7, 0, 10, 326 },
			["Lepson|nazgrim"] = { 4, 3, -6, 1097 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 466 },
			["Atreyuz|galakras"] = { 4, 2, 19, 826 },
			["Dankenbrew|lei-shen"] = { 4, 2, 19, 826 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 675 },
			["Creamx|raden"] = { 2, 3, -18, 749 },
			["Jung|immerseus"] = { 2, 3, 27, 1066 },
			["Volcoom|pagle"] = { 2, 3, -13, 880 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 537 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 646 },
			["Strikebike|pagle"] = { 1, 3, 23, 815 },
			["Champlock|raden"] = { 2, 1, 3, 834 },
			["Roaches|raden"] = { 3, 0, 7, 1117 },
			["Survivorzx|raden"] = { 2, 1, -2, 1006 },
			["Theweave|raden"] = { 2, 1, -8, 834 },
			["Chrisffs|pagle"] = { 1, 1, 11, 826 },
			["Delvina|raden"] = { 1, 1, -5, 895 },
			["Drogon|immerseus"] = { 1, 1, 4, 832 },
			["Gogo|raden"] = { 2, 0, 31, 838 },
			["Gooseus|pagle"] = { 1, 1, 0, 1129 },
			["Killa|immerseus"] = { 0, 2, -18, 816 },
			["Nvxl|pagle"] = { 1, 1, -11, 956 },
			["Sheerwill|pagle"] = { 2, 0, 7, 1160 },
			["Xatica|pagle"] = { 1, 1, 7, 956 },
			["Xatyka|pagle"] = { 1, 1, -4, 934 },
			["Xièxiè|raden"] = { 1, 1, 22, 665 },
			["Acee|immerseus"] = { 0, 1, -3, 826 },
			["Codiplay|pagle"] = { 0, 1, -8, 466 },
			["Hoo|raden"] = { 0, 1, -2, 826 },
			["Killshot|immerseus"] = { 1, 0, 11, 778 },
			["Poolzyo|raden"] = { 1, 0, 10, 579 },
			["Røach|raden"] = { 1, 0, 16, 577 },
			["Savvy|immerseus"] = { 0, 1, 0, 803 },
			["Topstockron|immerseus"] = { 0, 1, 0, 871 },
			["Verdex|raden"] = { 0, 1, -14, 466 },
		},
	},
}

