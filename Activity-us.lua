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
	built = 1796151591,
	builtText = "2026-12-01 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Antartik|lei-shen"] = { 7, 0, 28, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Antartik|lei-shen"] = { 7, 0, 28, 45 },
			["Møonxz|raden"] = { 0, 3, -9, 108 },
			["Møønzx|galakras"] = { 0, 3, -15, 131 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 108 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Antartik|lei-shen"] = { 7, 0, 28, 45 },
			["Møonxz|raden"] = { 0, 3, -9, 108 },
			["Møønzx|galakras"] = { 0, 3, -15, 131 },
			["Aalterego|pagle"] = { 0, 1, -13, 225 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 108 },
			["Sashastorm|pagle"] = { 1, 0, 22, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 7, 16, -125, 493 },
			["Sifus|pagle"] = { 7, 16, -99, 404 },
			["Aleves|pagle"] = { 19, 2, 313, 642 },
			["Fingrplay|raden"] = { 2, 8, 29, 678 },
			["Guanyîn|raden"] = { 3, 7, -46, 660 },
			["Nilio|raden"] = { 2, 8, -22, 677 },
			["Radendznuts|raden"] = { 3, 7, -43, 657 },
			["Møonxz|raden"] = { 3, 6, -2, 108 },
			["Sashastorm|pagle"] = { 1, 7, 7, 225 },
			["Antartik|lei-shen"] = { 7, 0, 28, 45 },
			["Dabddaddy|raden"] = { 3, 1, 24, 546 },
			["Mòónfirebeam|raden"] = { 3, 1, 8, 547 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 658 },
			["Møønzx|galakras"] = { 0, 3, -15, 131 },
			["Sheerwill|pagle"] = { 1, 2, 3, 596 },
			["Dorsil|galakras"] = { 1, 1, -8, 709 },
			["Livingsteak|galakras"] = { 0, 2, -6, 584 },
			["Aalterego|pagle"] = { 0, 1, -13, 225 },
			["Fabermors|pagle"] = { 0, 1, -6, 584 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 108 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fctry|raden"] = { 25, 24, 28, 729 },
			["Rëyy|raden"] = { 25, 24, 78, 728 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 743 },
			["Virtuoso|raden"] = { 23, 19, -43, 746 },
			["Pisch|arugal-au"] = { 12, 23, -165, 493 },
			["Sifus|pagle"] = { 12, 23, -117, 404 },
			["Atreyuz|galakras"] = { 18, 16, 34, 827 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 828 },
			["Guanyîn|raden"] = { 11, 16, -51, 660 },
			["Radendznuts|raden"] = { 11, 16, -40, 657 },
			["Fingrplay|raden"] = { 6, 18, 115, 678 },
			["Aleves|pagle"] = { 19, 2, 313, 642 },
			["Sponsorx|raden"] = { 13, 8, 594, 886 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 944 },
			["Roach|raden"] = { 8, 12, -42, 959 },
			["Drzynphd|raden"] = { 16, 3, -32, 872 },
			["Teatable|raden"] = { 16, 3, -32, 871 },
			["Champmage|raden"] = { 9, 5, 22, 886 },
			["Fabermors|pagle"] = { 2, 12, -27, 584 },
			["Sandbunny|pagle"] = { 12, 2, 80, 752 },
			["Tigrexwp|raden"] = { 12, 2, 44, 750 },
			["Nilio|raden"] = { 4, 9, 14, 677 },
			["Bbqwingz|raden"] = { 4, 7, 17, 764 },
			["Codiplay|pagle"] = { 4, 7, -52, 764 },
			["Echodotx|raden"] = { 5, 6, 22, 856 },
			["Gelonad|raden"] = { 5, 6, 77, 857 },
			["Imperïa|pagle"] = { 7, 4, 5, 965 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 964 },
			["Dabddaddy|raden"] = { 4, 6, 11, 546 },
			["Møonxz|raden"] = { 3, 7, -7, 108 },
			["Tharealnerds|pagle"] = { 7, 3, 17, 792 },
			["Apechamp|raden"] = { 4, 4, 24, 855 },
			["Cnty|pagle"] = { 0, 8, 0, 944 },
			["Sashastorm|pagle"] = { 1, 7, 7, 225 },
			["Sombodee|pagle"] = { 2, 6, -39, 1007 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 1005 },
			["Antartik|lei-shen"] = { 7, 0, 28, 45 },
			["Drogon|immerseus"] = { 4, 3, 11, 818 },
			["Tamerak|raden"] = { 3, 4, 3, 986 },
			["Bamboi|pagle"] = { 2, 4, 3, 975 },
			["Buckup|pagle"] = { 3, 3, -2, 812 },
			["Cconsequence|raden"] = { 5, 1, 61, 728 },
			["Hifukface|raden"] = { 3, 3, 4, 811 },
			["Horniaf|pagle"] = { 2, 4, 2, 974 },
			["Sheerwill|pagle"] = { 3, 3, 18, 596 },
			["Jujubeanz|raden"] = { 4, 1, 21, 738 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 547 },
			["Donceno|nazgrim"] = { 0, 4, -36, 898 },
			["Euspy|raden"] = { 4, 0, 90, 1089 },
			["Igothis|galakras"] = { 0, 4, -36, 764 },
			["Rettek|raden"] = { 0, 4, 0, 1016 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 1309 },
			["Garnaby|pagle"] = { 1, 2, 0, 851 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 658 },
			["Møønzx|galakras"] = { 0, 3, -15, 131 },
			["Nf|raden"] = { 2, 1, 15, 879 },
			["Pablosanchez|raden"] = { 2, 1, 17, 764 },
			["Saintarmor|pagle"] = { 1, 2, -7, 841 },
			["Carnilumen|pagle"] = { 0, 2, -6, 944 },
			["Dorsil|galakras"] = { 1, 1, -8, 709 },
			["Jumpercablez|raden"] = { 0, 2, -27, 934 },
			["Livingsteak|galakras"] = { 0, 2, -6, 584 },
			["Plumxo|raden"] = { 2, 0, 20, 1054 },
			["Terentino|raden"] = { 2, 0, 36, 1037 },
			["Aalterego|pagle"] = { 0, 1, -13, 225 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1133 },
			["Electabuzz|raden"] = { 1, 0, 8, 1032 },
			["Hifvckface|raden"] = { 1, 0, 7, 1074 },
			["Lôukî|pagle"] = { 0, 1, -3, 1358 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 108 },
			["Wongers|raden"] = { 0, 1, -11, 855 },
		},
	},
}

