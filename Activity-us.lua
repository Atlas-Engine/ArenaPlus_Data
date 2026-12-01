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
	built = 1796158806,
	builtText = "2026-12-01 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 13, 0, 75, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 13, 0, 75, 35 },
			["Møønzx|galakras"] = { 11, 0, 49, 82 },
			["Antartik|lei-shen"] = { 7, 0, 28, 165 },
			["Firephantom|immerseus"] = { 0, 5, -43, 63 },
			["Poizøønzx|galakras"] = { 1, 0, 1, 75 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 66 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 3, 34, 82 },
			["Nikotina|galakras"] = { 13, 0, 75, 35 },
			["Antartik|lei-shen"] = { 7, 0, 28, 165 },
			["Firephantom|immerseus"] = { 0, 5, -43, 63 },
			["Møonxz|raden"] = { 0, 3, -9, 228 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 75 },
			["Aalterego|pagle"] = { 0, 1, -13, 345 },
			["Sashastorm|pagle"] = { 1, 0, 22, 345 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 66 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sifus|pagle"] = { 7, 16, -99, 524 },
			["Møønzx|galakras"] = { 11, 3, 34, 82 },
			["Pisch|arugal-au"] = { 5, 9, -73, 613 },
			["Nikotina|galakras"] = { 13, 0, 75, 35 },
			["Møonxz|raden"] = { 3, 6, -2, 228 },
			["Sashastorm|pagle"] = { 1, 7, 7, 345 },
			["Antartik|lei-shen"] = { 7, 0, 28, 165 },
			["Firephantom|immerseus"] = { 0, 5, -43, 63 },
			["Dabddaddy|raden"] = { 3, 1, 24, 666 },
			["Mòónfirebeam|raden"] = { 3, 1, 8, 668 },
			["Sheerwill|pagle"] = { 1, 2, 3, 716 },
			["Livingsteak|galakras"] = { 0, 2, -6, 704 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 75 },
			["Aalterego|pagle"] = { 0, 1, -13, 345 },
			["Fabermors|pagle"] = { 0, 1, -6, 704 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 66 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fctry|raden"] = { 25, 24, 28, 850 },
			["Rëyy|raden"] = { 25, 24, 78, 848 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 863 },
			["Virtuoso|raden"] = { 23, 19, -43, 867 },
			["Pisch|arugal-au"] = { 12, 23, -165, 613 },
			["Sifus|pagle"] = { 12, 23, -117, 524 },
			["Atreyuz|galakras"] = { 18, 16, 34, 948 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 948 },
			["Guanyîn|raden"] = { 11, 16, -51, 780 },
			["Radendznuts|raden"] = { 11, 16, -40, 777 },
			["Fingrplay|raden"] = { 6, 18, 115, 798 },
			["Aleves|pagle"] = { 19, 2, 313, 762 },
			["Sponsorx|raden"] = { 13, 8, 594, 1006 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 1064 },
			["Roach|raden"] = { 8, 12, -42, 1079 },
			["Drzynphd|raden"] = { 16, 3, -32, 993 },
			["Teatable|raden"] = { 16, 3, -32, 991 },
			["Champmage|raden"] = { 9, 5, 22, 1006 },
			["Fabermors|pagle"] = { 2, 12, -27, 704 },
			["Møønzx|galakras"] = { 11, 3, 34, 82 },
			["Sandbunny|pagle"] = { 12, 2, 80, 873 },
			["Tigrexwp|raden"] = { 12, 2, 44, 870 },
			["Nikotina|galakras"] = { 13, 0, 75, 35 },
			["Nilio|raden"] = { 4, 9, 14, 797 },
			["Bbqwingz|raden"] = { 4, 7, 17, 884 },
			["Codiplay|pagle"] = { 4, 7, -52, 884 },
			["Echodotx|raden"] = { 5, 6, 22, 976 },
			["Gelonad|raden"] = { 5, 6, 77, 977 },
			["Imperïa|pagle"] = { 7, 4, 5, 1085 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 1084 },
			["Dabddaddy|raden"] = { 4, 6, 11, 666 },
			["Møonxz|raden"] = { 3, 7, -7, 228 },
			["Tharealnerds|pagle"] = { 7, 3, 17, 913 },
			["Apechamp|raden"] = { 4, 4, 24, 975 },
			["Cnty|pagle"] = { 0, 8, 0, 1064 },
			["Sashastorm|pagle"] = { 1, 7, 7, 345 },
			["Sombodee|pagle"] = { 2, 6, -39, 1127 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 1125 },
			["Antartik|lei-shen"] = { 7, 0, 28, 165 },
			["Drogon|immerseus"] = { 4, 3, 11, 938 },
			["Tamerak|raden"] = { 3, 4, 3, 1106 },
			["Bamboi|pagle"] = { 2, 4, 3, 1095 },
			["Buckup|pagle"] = { 3, 3, -2, 932 },
			["Cconsequence|raden"] = { 5, 1, 61, 848 },
			["Hifukface|raden"] = { 3, 3, 4, 932 },
			["Horniaf|pagle"] = { 2, 4, 2, 1095 },
			["Sheerwill|pagle"] = { 3, 3, 18, 716 },
			["Firephantom|immerseus"] = { 0, 5, -43, 63 },
			["Jujubeanz|raden"] = { 4, 1, 21, 858 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 668 },
			["Donceno|nazgrim"] = { 0, 4, -36, 1018 },
			["Euspy|raden"] = { 4, 0, 90, 1209 },
			["Igothis|galakras"] = { 0, 4, -36, 884 },
			["Rettek|raden"] = { 0, 4, 0, 1137 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 1429 },
			["Garnaby|pagle"] = { 1, 2, 0, 972 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 779 },
			["Nf|raden"] = { 2, 1, 15, 999 },
			["Pablosanchez|raden"] = { 2, 1, 17, 884 },
			["Saintarmor|pagle"] = { 1, 2, -7, 961 },
			["Carnilumen|pagle"] = { 0, 2, -6, 1064 },
			["Dorsil|galakras"] = { 1, 1, -8, 829 },
			["Jumpercablez|raden"] = { 0, 2, -27, 1055 },
			["Livingsteak|galakras"] = { 0, 2, -6, 704 },
			["Plumxo|raden"] = { 2, 0, 20, 1174 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 75 },
			["Terentino|raden"] = { 2, 0, 36, 1157 },
			["Aalterego|pagle"] = { 0, 1, -13, 345 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1254 },
			["Electabuzz|raden"] = { 1, 0, 8, 1153 },
			["Hifvckface|raden"] = { 1, 0, 7, 1194 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 66 },
			["Wongers|raden"] = { 0, 1, -11, 975 },
		},
	},
}

