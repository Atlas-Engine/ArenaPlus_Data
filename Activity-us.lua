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
	built = 1796849993,
	builtText = "2026-12-09 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Poizøønzx|galakras"] = { 2, 0, 2, 58 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Poizøønzx|galakras"] = { 2, 0, 2, 58 },
			["Euspy|raden"] = { 1, 0, 20, 90 },
			["Pablosanchez|raden"] = { 0, 1, -3, 106 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Poizøønzx|galakras"] = { 2, 0, 2, 58 },
			["Euspy|raden"] = { 1, 0, 20, 90 },
			["Pablosanchez|raden"] = { 0, 1, -3, 106 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 681 },
			["Reckology|raden"] = { 10, 8, -57, 681 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 706 },
			["Headchef|raden"] = { 3, 5, -12, 660 },
			["Jimcramer|raden"] = { 5, 0, 2, 566 },
			["Nebubanana|raden"] = { 3, 2, 17, 648 },
			["Møønzx|galakras"] = { 3, 0, 9, 706 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 58 },
			["Codiplay|pagle"] = { 0, 1, -8, 706 },
			["Euspy|raden"] = { 1, 0, 20, 90 },
			["Mòónfirebeam|raden"] = { 0, 1, -10, 706 },
			["Pablosanchez|raden"] = { 0, 1, -3, 106 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 51 },
			["Verdex|raden"] = { 0, 1, -14, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Teatable|raden"] = { 20, 9, -104, 824 },
			["Reckington|raden"] = { 17, 7, 16, 803 },
			["Xntrixxz|arugal-au"] = { 17, 7, 10, 803 },
			["Arator|nazgrim"] = { 18, 5, 210, 1212 },
			["Nebuboom|nazgrim"] = { 11, 12, 7, 816 },
			["Regd|nazgrim"] = { 18, 5, 186, 1211 },
			["Guanyîn|raden"] = { 9, 13, -67, 776 },
			["Gymsharkbadi|arugal-au"] = { 10, 8, 63, 681 },
			["Raijinkumax|pagle"] = { 6, 12, -64, 814 },
			["Reckology|raden"] = { 10, 8, -57, 681 },
			["Roaçh|raden"] = { 9, 7, 87, 825 },
			["Spongethroby|pagle"] = { 9, 7, 137, 822 },
			["Drzynphd|raden"] = { 11, 4, -36, 979 },
			["Fatmanscoop|raden"] = { 7, 8, -40, 706 },
			["Slumplord|raden"] = { 7, 8, 38, 758 },
			["Sashastorm|pagle"] = { 2, 12, -48, 1145 },
			["Pablosanchez|raden"] = { 6, 7, 13, 106 },
			["Slumpbucks|raden"] = { 5, 8, 4, 744 },
			["Statticw|arugal-au"] = { 10, 3, -9, 731 },
			["Gelonad|raden"] = { 6, 6, 22, 1019 },
			["Isabellee|raden"] = { 3, 8, -33, 837 },
			["Lavablob|pagle"] = { 6, 5, 1, 816 },
			["Møønzx|galakras"] = { 8, 3, 3, 706 },
			["Ohmsnothing|galakras"] = { 8, 2, 94, 1109 },
			["Daburghcuz|pagle"] = { 4, 5, -63, 1085 },
			["Killstrike|immerseus"] = { 4, 5, -26, 1085 },
			["Liopleurodon|nazgrim"] = { 4, 5, -1, 1152 },
			["Littman|raden"] = { 2, 7, 13, 838 },
			["Tharealnerds|pagle"] = { 4, 5, 70, 1146 },
			["Aisten|galakras"] = { 2, 6, 5, 939 },
			["Headchef|raden"] = { 3, 5, -12, 660 },
			["Icarryhim|galakras"] = { 2, 6, -4, 937 },
			["Møonxz|raden"] = { 7, 1, 34, 1162 },
			["Nebubanana|raden"] = { 3, 5, -12, 648 },
			["Tamerak|raden"] = { 3, 5, 15, 915 },
			["Jimcramer|raden"] = { 7, 0, 10, 566 },
			["Lepson|nazgrim"] = { 4, 3, -6, 1337 },
			["Mòónfirebeam|raden"] = { 3, 4, -21, 706 },
			["Atreyuz|galakras"] = { 4, 2, 19, 1066 },
			["Dankenbrew|lei-shen"] = { 4, 2, 19, 1066 },
			["Bluntsntits|pagle"] = { 2, 3, -5, 915 },
			["Creamx|raden"] = { 2, 3, -18, 989 },
			["Jung|immerseus"] = { 2, 3, 27, 1306 },
			["Volcoom|pagle"] = { 2, 3, -13, 1120 },
			["Juicedaddy|pagle"] = { 3, 1, 21, 777 },
			["Nebupeach|nazgrim"] = { 0, 4, -40, 886 },
			["Strikebike|pagle"] = { 1, 3, 23, 1055 },
			["Champlock|raden"] = { 2, 1, 3, 1074 },
			["Roaches|raden"] = { 3, 0, 7, 1357 },
			["Survivorzx|raden"] = { 2, 1, -2, 1246 },
			["Theweave|raden"] = { 2, 1, -8, 1074 },
			["Chrisffs|pagle"] = { 1, 1, 11, 1066 },
			["Delvina|raden"] = { 1, 1, -5, 1135 },
			["Drogon|immerseus"] = { 1, 1, 4, 1072 },
			["Gogo|raden"] = { 2, 0, 31, 1078 },
			["Gooseus|pagle"] = { 1, 1, 0, 1369 },
			["Killa|immerseus"] = { 0, 2, -18, 1056 },
			["Nvxl|pagle"] = { 1, 1, -11, 1196 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 58 },
			["Sheerwill|pagle"] = { 2, 0, 7, 1400 },
			["Xatica|pagle"] = { 1, 1, 7, 1196 },
			["Xatyka|pagle"] = { 1, 1, -4, 1174 },
			["Xièxiè|raden"] = { 1, 1, 22, 905 },
			["Acee|immerseus"] = { 0, 1, -3, 1066 },
			["Codiplay|pagle"] = { 0, 1, -8, 706 },
			["Euspy|raden"] = { 1, 0, 20, 90 },
			["Hoo|raden"] = { 0, 1, -2, 1066 },
			["Killshot|immerseus"] = { 1, 0, 11, 1018 },
			["Poolzyo|raden"] = { 1, 0, 10, 819 },
			["Røach|raden"] = { 1, 0, 16, 817 },
			["Savvy|immerseus"] = { 0, 1, 0, 1043 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 51 },
			["Topstockron|immerseus"] = { 0, 1, 0, 1111 },
			["Verdex|raden"] = { 0, 1, -14, 706 },
		},
	},
}

