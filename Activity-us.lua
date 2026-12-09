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
	built = 1796839192,
	builtText = "2026-12-09 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 9, 13, -67, 596 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 501 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 634 },
			["Reckology|raden"] = { 10, 8, -57, 501 },
			["Xntrixxz|arugal-au"] = { 14, 4, 27, 623 },
			["Roaçh|raden"] = { 9, 7, 87, 645 },
			["Spongethroby|pagle"] = { 9, 7, 137, 642 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 526 },
			["Reckington|raden"] = { 11, 4, -2, 623 },
			["Slumplord|raden"] = { 7, 8, 38, 578 },
			["Teatable|raden"] = { 9, 5, -52, 644 },
			["Statticw|arugal-au"] = { 10, 3, -9, 551 },
			["Isabellee|raden"] = { 3, 8, -33, 657 },
			["Lavablob|pagle"] = { 6, 5, 1, 636 },
			["Nebuboom|nazgrim"] = { 6, 5, -13, 636 },
			["Littman|raden"] = { 2, 7, 13, 658 },
			["Headchef|raden"] = { 3, 5, -12, 480 },
			["Nebubanana|raden"] = { 3, 5, -12, 468 },
			["Jimcramer|raden"] = { 5, 0, 2, 386 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 597 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 706 },
			["Møønzx|galakras"] = { 3, 0, 9, 526 },
			["Mòónfirebeam|raden"] = { 1, 1, -7, 526 },
			["Codiplay|pagle"] = { 0, 1, -8, 526 },
			["Poolzyo|raden"] = { 1, 0, 10, 639 },
			["Røach|raden"] = { 1, 0, 16, 637 },
			["Slumpbucks|raden"] = { 0, 1, -6, 564 },
			["Verdex|raden"] = { 0, 1, -14, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Teatable|raden"] = { 20, 9, -104, 644 },
			["Reckington|raden"] = { 17, 7, 16, 623 },
			["Xntrixxz|arugal-au"] = { 17, 7, 10, 623 },
			["Arator|nazgrim"] = { 18, 5, 210, 1032 },
			["Nebuboom|nazgrim"] = { 11, 12, 7, 636 },
			["Regd|nazgrim"] = { 18, 5, 186, 1031 },
			["Guanyîn|raden"] = { 9, 13, -67, 596 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 501 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 634 },
			["Reckology|raden"] = { 10, 8, -57, 501 },
			["Roaçh|raden"] = { 9, 7, 87, 645 },
			["Spongethroby|pagle"] = { 9, 7, 137, 642 },
			["Drzynphd|raden"] = { 11, 4, -36, 799 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 526 },
			["Slumplord|raden"] = { 7, 8, 38, 578 },
			["Sashastorm|pagle"] = { 2, 12, -48, 965 },
			["Slumpbucks|raden"] = { 5, 8, 4, 564 },
			["Statticw|arugal-au"] = { 10, 3, -9, 551 },
			["Gelonad|raden"] = { 6, 6, 22, 839 },
			["Pablosanchez|raden"] = { 6, 6, 16, 839 },
			["Isabellee|raden"] = { 3, 8, -33, 657 },
			["Lavablob|pagle"] = { 6, 5, 1, 636 },
			["Møønzx|galakras"] = { 8, 3, 3, 526 },
			["Ohmsnothing|galakras"] = { 8, 2, 94, 929 },
			["Daburghcuz|pagle"] = { 4, 5, -63, 905 },
			["Killstrike|immerseus"] = { 4, 5, -26, 905 },
			["Liopleurodon|nazgrim"] = { 4, 5, -1, 972 },
			["Littman|raden"] = { 2, 7, 13, 658 },
			["Tharealnerds|pagle"] = { 4, 5, 70, 966 },
			["Aisten|galakras"] = { 2, 6, 5, 759 },
			["Headchef|raden"] = { 3, 5, -12, 480 },
			["Icarryhim|galakras"] = { 2, 6, -4, 757 },
			["Møonxz|raden"] = { 7, 1, 34, 982 },
			["Nebubanana|raden"] = { 3, 5, -12, 468 },
			["Tamerak|raden"] = { 3, 5, 15, 735 },
			["Jimcramer|raden"] = { 7, 0, 10, 386 },
			["Lepson|nazgrim"] = { 4, 3, -6, 1157 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 526 },
			["Atreyuz|galakras"] = { 4, 2, 19, 886 },
			["Dankenbrew|lei-shen"] = { 4, 2, 19, 886 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 735 },
			["Creamx|raden"] = { 2, 3, -18, 809 },
			["Jung|immerseus"] = { 2, 3, 27, 1126 },
			["Volcoom|pagle"] = { 2, 3, -13, 940 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 597 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 706 },
			["Strikebike|pagle"] = { 1, 3, 23, 875 },
			["Champlock|raden"] = { 2, 1, 3, 894 },
			["Roaches|raden"] = { 3, 0, 7, 1177 },
			["Survivorzx|raden"] = { 2, 1, -2, 1066 },
			["Theweave|raden"] = { 2, 1, -8, 894 },
			["Chrisffs|pagle"] = { 1, 1, 11, 886 },
			["Delvina|raden"] = { 1, 1, -5, 955 },
			["Drogon|immerseus"] = { 1, 1, 4, 892 },
			["Gogo|raden"] = { 2, 0, 31, 898 },
			["Gooseus|pagle"] = { 1, 1, 0, 1189 },
			["Killa|immerseus"] = { 0, 2, -18, 876 },
			["Nvxl|pagle"] = { 1, 1, -11, 1016 },
			["Sheerwill|pagle"] = { 2, 0, 7, 1220 },
			["Xatica|pagle"] = { 1, 1, 7, 1016 },
			["Xatyka|pagle"] = { 1, 1, -4, 994 },
			["Xièxiè|raden"] = { 1, 1, 22, 725 },
			["Acee|immerseus"] = { 0, 1, -3, 886 },
			["Codiplay|pagle"] = { 0, 1, -8, 526 },
			["Hoo|raden"] = { 0, 1, -2, 886 },
			["Killshot|immerseus"] = { 1, 0, 11, 838 },
			["Poolzyo|raden"] = { 1, 0, 10, 639 },
			["Røach|raden"] = { 1, 0, 16, 637 },
			["Savvy|immerseus"] = { 0, 1, 0, 863 },
			["Topstockron|immerseus"] = { 0, 1, 0, 931 },
			["Verdex|raden"] = { 0, 1, -14, 526 },
		},
	},
}

