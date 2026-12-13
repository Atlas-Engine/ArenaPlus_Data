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
	built = 1797195586,
	builtText = "2026-12-13 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 37 },
			["Atreyuz|galakras"] = { 5, 0, 23, 11 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 11 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 1 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 33 },
			["Jackelinc|pagle"] = { 3, 0, 23, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 37 },
			["Atreyuz|galakras"] = { 5, 0, 23, 11 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 11 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 1 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 33 },
			["Jackelinc|pagle"] = { 3, 0, 23, 33 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 37 },
			["Atreyuz|galakras"] = { 5, 0, 23, 11 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 11 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 1 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 33 },
			["Jackelinc|pagle"] = { 3, 0, 23, 33 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 2, 62, 37 },
			["Atreyuz|galakras"] = { 5, 0, 23, 11 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 11 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 1 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 577 },
			["Pisch|arugal-au"] = { 3, 1, 38, 712 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 33 },
			["Jackelinc|pagle"] = { 3, 0, 23, 33 },
			["Lunchmeat|nazgrim"] = { 0, 3, -44, 577 },
			["Chotter|pagle"] = { 0, 2, -5, 646 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 713 },
			["Møønzx|galakras"] = { 1, 1, -11, 577 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 693 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 913 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 937 },
			["Gogo|raden"] = { 16, 16, 26, 828 },
			["Zuragoo|pagle"] = { 15, 12, 106, 804 },
			["Bullshööt|galakras"] = { 14, 12, 7, 866 },
			["Hewters|lei-shen"] = { 10, 16, 173, 37 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 826 },
			["Statt|arugal-au"] = { 15, 7, 69, 990 },
			["Phöoba|pagle"] = { 12, 8, 46, 849 },
			["Dohrow|pagle"] = { 9, 10, -2, 849 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 932 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 732 },
			["Marathonpro|pagle"] = { 11, 4, 206, 757 },
			["Shiski|raden"] = { 11, 4, 207, 830 },
			["Dankorbs|pagle"] = { 7, 7, 24, 1008 },
			["Ivana|galakras"] = { 7, 7, -1, 1011 },
			["Rëyy|raden"] = { 5, 9, -69, 937 },
			["Fatmanscoop|raden"] = { 10, 2, 43, 577 },
			["Chotter|pagle"] = { 0, 11, -31, 646 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 871 },
			["Imperïa|pagle"] = { 8, 2, 46, 1135 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 937 },
			["Swlfty|raden"] = { 9, 1, 54, 937 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1141 },
			["Darkferocity|pagle"] = { 6, 3, 87, 949 },
			["Dominis|lei-shen"] = { 4, 5, 89, 809 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 731 },
			["Palalazy|pagle"] = { 5, 4, 35, 849 },
			["Stattic|arugal-au"] = { 8, 1, 25, 896 },
			["Fingrplay|raden"] = { 4, 4, 73, 937 },
			["Strikebike|pagle"] = { 4, 4, 67, 1127 },
			["Mikaylaa|raden"] = { 3, 4, -25, 988 },
			["Pablosanchez|raden"] = { 1, 6, -55, 991 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 577 },
			["Atreyuz|galakras"] = { 5, 0, 23, 11 },
			["Cobrä|pagle"] = { 0, 5, -23, 1431 },
			["Cohenx|pagle"] = { 1, 4, -12, 1223 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 11 },
			["Jimcramer|raden"] = { 3, 2, 2, 804 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 1 },
			["Jujubeanz|raden"] = { 3, 2, 17, 960 },
			["Protmain|raden"] = { 2, 3, -11, 899 },
			["Skrylur|pagle"] = { 0, 5, -23, 1432 },
			["Statticw|arugal-au"] = { 4, 1, 11, 956 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1224 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 811 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 723 },
			["Anytips|pagle"] = { 2, 2, 1, 791 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 791 },
			["Cvs|raden"] = { 4, 0, 60, 1142 },
			["Gelonad|raden"] = { 1, 3, -29, 997 },
			["Hairyarms|raden"] = { 4, 0, 41, 1173 },
			["Hifukface|raden"] = { 4, 0, 30, 1302 },
			["Maddlexie|pagle"] = { 1, 3, -13, 1117 },
			["Pisch|arugal-au"] = { 3, 1, 38, 712 },
			["Sheerwill|pagle"] = { 1, 3, -13, 1123 },
			["Spongeboby|pagle"] = { 3, 1, 24, 808 },
			["Bdx|raden"] = { 3, 0, 6, 1426 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 33 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 1117 },
			["Jackelinc|pagle"] = { 3, 0, 23, 33 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1266 },
			["Mistyxo|raden"] = { 3, 0, 25, 974 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 774 },
			["Bobertx|raden"] = { 2, 0, 2, 757 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 1082 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 713 },
			["Lukew|pagle"] = { 2, 0, 28, 774 },
			["Møønzx|galakras"] = { 1, 1, -11, 577 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 693 },
			["Simplebleeds|raden"] = { 1, 1, 16, 1426 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 929 },
			["Sabracadabra|raden"] = { 0, 1, 0, 864 },
		},
	},
}

