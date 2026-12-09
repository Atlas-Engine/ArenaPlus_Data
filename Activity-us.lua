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
	built = 1796831990,
	builtText = "2026-12-09 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 5, 0, 2, 266 },
			["Nebubanana|raden"] = { 3, 0, 39, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Teatable|raden"] = { 16, 8, -101, 524 },
			["Guanyîn|raden"] = { 9, 13, -67, 476 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 381 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 514 },
			["Reckington|raden"] = { 14, 4, 32, 503 },
			["Reckology|raden"] = { 10, 8, -57, 381 },
			["Xntrixxz|arugal-au"] = { 14, 4, 27, 503 },
			["Roaçh|raden"] = { 9, 7, 87, 524 },
			["Spongethroby|pagle"] = { 9, 7, 137, 522 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 406 },
			["Slumplord|raden"] = { 7, 8, 38, 458 },
			["Statticw|arugal-au"] = { 10, 3, -9, 431 },
			["Isabellee|raden"] = { 3, 8, -33, 537 },
			["Lavablob|pagle"] = { 6, 5, 1, 516 },
			["Nebuboom|nazgrim"] = { 6, 5, -13, 516 },
			["Drzynphd|raden"] = { 7, 3, -41, 679 },
			["Littman|raden"] = { 2, 7, 13, 538 },
			["Aisten|galakras"] = { 2, 6, 5, 639 },
			["Headchef|raden"] = { 3, 5, -12, 360 },
			["Icarryhim|galakras"] = { 2, 6, -4, 637 },
			["Nebubanana|raden"] = { 3, 5, -12, 348 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 406 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 615 },
			["Creamx|raden"] = { 2, 3, -18, 689 },
			["Gelonad|raden"] = { 3, 2, 14, 719 },
			["Jimcramer|raden"] = { 5, 0, 2, 266 },
			["Pablosanchez|raden"] = { 3, 2, 11, 719 },
			["Tamerak|raden"] = { 2, 3, 8, 615 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 477 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 586 },
			["Møønzx|galakras"] = { 3, 0, 9, 406 },
			["Xièxiè|raden"] = { 1, 1, 22, 605 },
			["Codiplay|pagle"] = { 0, 1, -8, 406 },
			["Killshot|immerseus"] = { 1, 0, 11, 718 },
			["Poolzyo|raden"] = { 1, 0, 10, 519 },
			["Røach|raden"] = { 1, 0, 16, 517 },
			["Slumpbucks|raden"] = { 0, 1, -6, 444 },
			["Verdex|raden"] = { 0, 1, -14, 406 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Teatable|raden"] = { 20, 9, -104, 524 },
			["Reckington|raden"] = { 17, 7, 16, 503 },
			["Xntrixxz|arugal-au"] = { 17, 7, 10, 503 },
			["Arator|nazgrim"] = { 18, 5, 210, 912 },
			["Nebuboom|nazgrim"] = { 11, 12, 7, 516 },
			["Regd|nazgrim"] = { 18, 5, 186, 911 },
			["Guanyîn|raden"] = { 9, 13, -67, 476 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 381 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 514 },
			["Reckology|raden"] = { 10, 8, -57, 381 },
			["Roaçh|raden"] = { 9, 7, 87, 524 },
			["Spongethroby|pagle"] = { 9, 7, 137, 522 },
			["Drzynphd|raden"] = { 11, 4, -36, 679 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 406 },
			["Slumplord|raden"] = { 7, 8, 38, 458 },
			["Sashastorm|pagle"] = { 2, 12, -48, 845 },
			["Slumpbucks|raden"] = { 5, 8, 4, 444 },
			["Statticw|arugal-au"] = { 10, 3, -9, 431 },
			["Gelonad|raden"] = { 6, 6, 22, 719 },
			["Pablosanchez|raden"] = { 6, 6, 16, 719 },
			["Isabellee|raden"] = { 3, 8, -33, 537 },
			["Lavablob|pagle"] = { 6, 5, 1, 516 },
			["Møønzx|galakras"] = { 8, 3, 3, 406 },
			["Ohmsnothing|galakras"] = { 8, 2, 94, 809 },
			["Daburghcuz|pagle"] = { 4, 5, -63, 785 },
			["Killstrike|immerseus"] = { 4, 5, -26, 785 },
			["Liopleurodon|nazgrim"] = { 4, 5, -1, 852 },
			["Littman|raden"] = { 2, 7, 13, 538 },
			["Tharealnerds|pagle"] = { 4, 5, 70, 846 },
			["Aisten|galakras"] = { 2, 6, 5, 639 },
			["Headchef|raden"] = { 3, 5, -12, 360 },
			["Icarryhim|galakras"] = { 2, 6, -4, 637 },
			["Møonxz|raden"] = { 7, 1, 34, 862 },
			["Nebubanana|raden"] = { 3, 5, -12, 348 },
			["Tamerak|raden"] = { 3, 5, 15, 615 },
			["Jimcramer|raden"] = { 7, 0, 10, 266 },
			["Lepson|nazgrim"] = { 4, 3, -6, 1037 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 406 },
			["Atreyuz|galakras"] = { 4, 2, 19, 766 },
			["Dankenbrew|lei-shen"] = { 4, 2, 19, 766 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 615 },
			["Creamx|raden"] = { 2, 3, -18, 689 },
			["Jung|immerseus"] = { 2, 3, 27, 1006 },
			["Volcoom|pagle"] = { 2, 3, -13, 820 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 477 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 586 },
			["Strikebike|pagle"] = { 1, 3, 23, 755 },
			["Champlock|raden"] = { 2, 1, 3, 774 },
			["Drlovee|benediction"] = { 0, 3, -11, 1404 },
			["Roaches|raden"] = { 3, 0, 7, 1057 },
			["Survivorzx|raden"] = { 2, 1, -2, 946 },
			["Theweave|raden"] = { 2, 1, -8, 774 },
			["Chrisffs|pagle"] = { 1, 1, 11, 766 },
			["Delvina|raden"] = { 1, 1, -5, 835 },
			["Drogon|immerseus"] = { 1, 1, 4, 772 },
			["Gogo|raden"] = { 2, 0, 31, 778 },
			["Gooseus|pagle"] = { 1, 1, 0, 1069 },
			["Killa|immerseus"] = { 0, 2, -18, 756 },
			["Nvxl|pagle"] = { 1, 1, -11, 896 },
			["Sheerwill|pagle"] = { 2, 0, 7, 1100 },
			["Xatica|pagle"] = { 1, 1, 7, 896 },
			["Xatyka|pagle"] = { 1, 1, -4, 874 },
			["Xièxiè|raden"] = { 1, 1, 22, 605 },
			["Acee|immerseus"] = { 0, 1, -3, 766 },
			["Codiplay|pagle"] = { 0, 1, -8, 406 },
			["Euspy|raden"] = { 0, 1, 0, 1405 },
			["Hoo|raden"] = { 0, 1, -2, 766 },
			["Killshot|immerseus"] = { 1, 0, 11, 718 },
			["Poolzyo|raden"] = { 1, 0, 10, 519 },
			["Røach|raden"] = { 1, 0, 16, 517 },
			["Savvy|immerseus"] = { 0, 1, 0, 743 },
			["Topstockron|immerseus"] = { 0, 1, 0, 811 },
			["Verdex|raden"] = { 0, 1, -14, 406 },
		},
	},
}

