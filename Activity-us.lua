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
	built = 1796155199,
	builtText = "2026-12-01 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 0, 49, 22 },
			["Firephantom|immerseus"] = { 0, 5, -43, 3 },
			["Poizøønzx|galakras"] = { 1, 0, 1, 15 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 6 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 0, 49, 22 },
			["Antartik|lei-shen"] = { 7, 0, 28, 105 },
			["Firephantom|immerseus"] = { 0, 5, -43, 3 },
			["Møonxz|raden"] = { 0, 3, -9, 168 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 15 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 6 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 3, 34, 22 },
			["Antartik|lei-shen"] = { 7, 0, 28, 105 },
			["Firephantom|immerseus"] = { 0, 5, -43, 3 },
			["Møonxz|raden"] = { 0, 3, -9, 168 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 15 },
			["Aalterego|pagle"] = { 0, 1, -13, 285 },
			["Sashastorm|pagle"] = { 1, 0, 22, 285 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 6 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sifus|pagle"] = { 7, 16, -99, 464 },
			["Aleves|pagle"] = { 19, 2, 313, 702 },
			["Møønzx|galakras"] = { 11, 3, 34, 22 },
			["Pisch|arugal-au"] = { 5, 9, -73, 553 },
			["Radendznuts|raden"] = { 3, 7, -43, 717 },
			["Møonxz|raden"] = { 3, 6, -2, 168 },
			["Sashastorm|pagle"] = { 1, 7, 7, 285 },
			["Antartik|lei-shen"] = { 7, 0, 28, 105 },
			["Firephantom|immerseus"] = { 0, 5, -43, 3 },
			["Dabddaddy|raden"] = { 3, 1, 24, 606 },
			["Mòónfirebeam|raden"] = { 3, 1, 8, 607 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 719 },
			["Sheerwill|pagle"] = { 1, 2, 3, 656 },
			["Livingsteak|galakras"] = { 0, 2, -6, 644 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 15 },
			["Aalterego|pagle"] = { 0, 1, -13, 285 },
			["Fabermors|pagle"] = { 0, 1, -6, 644 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 6 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fctry|raden"] = { 25, 24, 28, 790 },
			["Rëyy|raden"] = { 25, 24, 78, 788 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 803 },
			["Virtuoso|raden"] = { 23, 19, -43, 807 },
			["Pisch|arugal-au"] = { 12, 23, -165, 553 },
			["Sifus|pagle"] = { 12, 23, -117, 464 },
			["Atreyuz|galakras"] = { 18, 16, 34, 887 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 888 },
			["Guanyîn|raden"] = { 11, 16, -51, 720 },
			["Radendznuts|raden"] = { 11, 16, -40, 717 },
			["Fingrplay|raden"] = { 6, 18, 115, 738 },
			["Aleves|pagle"] = { 19, 2, 313, 702 },
			["Sponsorx|raden"] = { 13, 8, 594, 946 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 1004 },
			["Roach|raden"] = { 8, 12, -42, 1019 },
			["Drzynphd|raden"] = { 16, 3, -32, 932 },
			["Teatable|raden"] = { 16, 3, -32, 931 },
			["Champmage|raden"] = { 9, 5, 22, 946 },
			["Fabermors|pagle"] = { 2, 12, -27, 644 },
			["Møønzx|galakras"] = { 11, 3, 34, 22 },
			["Sandbunny|pagle"] = { 12, 2, 80, 813 },
			["Tigrexwp|raden"] = { 12, 2, 44, 810 },
			["Nilio|raden"] = { 4, 9, 14, 737 },
			["Bbqwingz|raden"] = { 4, 7, 17, 824 },
			["Codiplay|pagle"] = { 4, 7, -52, 824 },
			["Echodotx|raden"] = { 5, 6, 22, 916 },
			["Gelonad|raden"] = { 5, 6, 77, 917 },
			["Imperïa|pagle"] = { 7, 4, 5, 1025 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 1024 },
			["Dabddaddy|raden"] = { 4, 6, 11, 606 },
			["Møonxz|raden"] = { 3, 7, -7, 168 },
			["Tharealnerds|pagle"] = { 7, 3, 17, 852 },
			["Apechamp|raden"] = { 4, 4, 24, 915 },
			["Cnty|pagle"] = { 0, 8, 0, 1004 },
			["Sashastorm|pagle"] = { 1, 7, 7, 285 },
			["Sombodee|pagle"] = { 2, 6, -39, 1067 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 1065 },
			["Antartik|lei-shen"] = { 7, 0, 28, 105 },
			["Drogon|immerseus"] = { 4, 3, 11, 878 },
			["Tamerak|raden"] = { 3, 4, 3, 1046 },
			["Bamboi|pagle"] = { 2, 4, 3, 1035 },
			["Buckup|pagle"] = { 3, 3, -2, 872 },
			["Cconsequence|raden"] = { 5, 1, 61, 788 },
			["Hifukface|raden"] = { 3, 3, 4, 871 },
			["Horniaf|pagle"] = { 2, 4, 2, 1035 },
			["Sheerwill|pagle"] = { 3, 3, 18, 656 },
			["Firephantom|immerseus"] = { 0, 5, -43, 3 },
			["Jujubeanz|raden"] = { 4, 1, 21, 798 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 607 },
			["Donceno|nazgrim"] = { 0, 4, -36, 958 },
			["Euspy|raden"] = { 4, 0, 90, 1149 },
			["Igothis|galakras"] = { 0, 4, -36, 824 },
			["Rettek|raden"] = { 0, 4, 0, 1076 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 1369 },
			["Garnaby|pagle"] = { 1, 2, 0, 912 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 719 },
			["Nf|raden"] = { 2, 1, 15, 939 },
			["Pablosanchez|raden"] = { 2, 1, 17, 824 },
			["Saintarmor|pagle"] = { 1, 2, -7, 901 },
			["Carnilumen|pagle"] = { 0, 2, -6, 1004 },
			["Dorsil|galakras"] = { 1, 1, -8, 769 },
			["Jumpercablez|raden"] = { 0, 2, -27, 995 },
			["Livingsteak|galakras"] = { 0, 2, -6, 644 },
			["Plumxo|raden"] = { 2, 0, 20, 1114 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 15 },
			["Terentino|raden"] = { 2, 0, 36, 1097 },
			["Aalterego|pagle"] = { 0, 1, -13, 285 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1194 },
			["Electabuzz|raden"] = { 1, 0, 8, 1093 },
			["Hifvckface|raden"] = { 1, 0, 7, 1134 },
			["Lôukî|pagle"] = { 0, 1, -3, 1418 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 6 },
			["Wongers|raden"] = { 0, 1, -11, 915 },
		},
	},
}

