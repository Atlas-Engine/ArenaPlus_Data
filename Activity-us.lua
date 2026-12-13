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
	built = 1797199190,
	builtText = "2026-12-13 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sheerwill|pagle"] = { 2, 2, 18, 9 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 97 },
			["Atreyuz|galakras"] = { 5, 0, 23, 71 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 71 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 62 },
			["Sheerwill|pagle"] = { 2, 2, 18, 9 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 93 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 35 },
			["Jackelinc|pagle"] = { 3, 0, 23, 93 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 97 },
			["Atreyuz|galakras"] = { 5, 0, 23, 71 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 71 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 62 },
			["Sheerwill|pagle"] = { 2, 2, 18, 9 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 93 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 35 },
			["Jackelinc|pagle"] = { 3, 0, 23, 93 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 77 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 97 },
			["Atreyuz|galakras"] = { 5, 0, 23, 71 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 71 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 62 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 637 },
			["Sheerwill|pagle"] = { 2, 2, 18, 9 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 93 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 35 },
			["Jackelinc|pagle"] = { 3, 0, 23, 93 },
			["Lunchmeat|nazgrim"] = { 0, 3, -44, 637 },
			["Chotter|pagle"] = { 0, 2, -5, 706 },
			["Møønzx|galakras"] = { 1, 1, -11, 637 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 77 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 973 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 997 },
			["Gogo|raden"] = { 16, 16, 26, 888 },
			["Zuragoo|pagle"] = { 15, 12, 106, 864 },
			["Bullshööt|galakras"] = { 14, 12, 7, 926 },
			["Hewters|lei-shen"] = { 10, 16, 173, 97 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 886 },
			["Statt|arugal-au"] = { 15, 7, 69, 1050 },
			["Phöoba|pagle"] = { 12, 8, 46, 909 },
			["Dohrow|pagle"] = { 9, 10, -2, 909 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 992 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 792 },
			["Marathonpro|pagle"] = { 11, 4, 206, 817 },
			["Shiski|raden"] = { 11, 4, 207, 890 },
			["Dankorbs|pagle"] = { 7, 7, 24, 1068 },
			["Ivana|galakras"] = { 7, 7, -1, 1071 },
			["Rëyy|raden"] = { 5, 9, -69, 997 },
			["Chotter|pagle"] = { 0, 11, -31, 706 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 931 },
			["Imperïa|pagle"] = { 8, 2, 46, 1195 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 997 },
			["Swlfty|raden"] = { 9, 1, 54, 997 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1201 },
			["Darkferocity|pagle"] = { 6, 3, 87, 1009 },
			["Dominis|lei-shen"] = { 4, 5, 89, 869 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 792 },
			["Palalazy|pagle"] = { 5, 4, 35, 909 },
			["Stattic|arugal-au"] = { 8, 1, 25, 956 },
			["Fingrplay|raden"] = { 4, 4, 73, 997 },
			["Sheerwill|pagle"] = { 3, 5, 5, 9 },
			["Strikebike|pagle"] = { 4, 4, 67, 1187 },
			["Mikaylaa|raden"] = { 3, 4, -25, 1048 },
			["Pablosanchez|raden"] = { 1, 6, -55, 1051 },
			["Fatmanscoop|raden"] = { 5, 1, 26, 637 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 637 },
			["Atreyuz|galakras"] = { 5, 0, 23, 71 },
			["Cohenx|pagle"] = { 1, 4, -12, 1284 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 71 },
			["Jimcramer|raden"] = { 3, 2, 2, 864 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 62 },
			["Jujubeanz|raden"] = { 3, 2, 17, 1020 },
			["Protmain|raden"] = { 2, 3, -11, 960 },
			["Statticw|arugal-au"] = { 4, 1, 11, 1016 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1284 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 871 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 783 },
			["Anytips|pagle"] = { 2, 2, 1, 851 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 851 },
			["Cvs|raden"] = { 4, 0, 60, 1202 },
			["Gelonad|raden"] = { 1, 3, -29, 1057 },
			["Hairyarms|raden"] = { 4, 0, 41, 1233 },
			["Maddlexie|pagle"] = { 1, 3, -13, 1177 },
			["Pisch|arugal-au"] = { 3, 1, 38, 773 },
			["Spongeboby|pagle"] = { 3, 1, 24, 868 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 93 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 1177 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 35 },
			["Jackelinc|pagle"] = { 3, 0, 23, 93 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1326 },
			["Mistyxo|raden"] = { 3, 0, 25, 1034 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 834 },
			["Bobertx|raden"] = { 2, 0, 2, 817 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 1142 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 773 },
			["Hifukface|raden"] = { 2, 0, 18, 1363 },
			["Lukew|pagle"] = { 2, 0, 28, 834 },
			["Møønzx|galakras"] = { 1, 1, -11, 637 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 753 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 989 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 77 },
			["Sabracadabra|raden"] = { 0, 1, 0, 924 },
		},
	},
}

