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
	built = 1797191998,
	builtText = "2026-12-13 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 5, 9, 97, 697 },
			["Marathonpro|pagle"] = { 10, 4, 187, 697 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 672 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 517 },
			["Chiokeme|arugal-au"] = { 2, 3, -40, 672 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 517 },
			["Pisch|arugal-au"] = { 3, 1, 38, 653 },
			["Absolutzero|nazgrim"] = { 1, 1, -3, 663 },
			["Bobertx|raden"] = { 2, 0, 2, 697 },
			["Chotter|pagle"] = { 0, 2, -5, 586 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 654 },
			["Møønzx|galakras"] = { 1, 1, -11, 517 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 633 },
			["Bichsluvsosa|pagle"] = { 1, 0, 16, 714 },
			["Lukew|pagle"] = { 1, 0, 14, 714 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 853 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 877 },
			["Gogo|raden"] = { 16, 16, 26, 769 },
			["Zuragoo|pagle"] = { 15, 12, 106, 744 },
			["Bullshööt|galakras"] = { 14, 12, 7, 807 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 766 },
			["Statt|arugal-au"] = { 15, 7, 69, 931 },
			["Hewters|lei-shen"] = { 6, 14, 111, 697 },
			["Phöoba|pagle"] = { 12, 8, 46, 789 },
			["Dohrow|pagle"] = { 9, 10, -2, 789 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 872 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 672 },
			["Marathonpro|pagle"] = { 11, 4, 206, 697 },
			["Shiski|raden"] = { 11, 4, 207, 770 },
			["Dankorbs|pagle"] = { 7, 7, 24, 948 },
			["Ivana|galakras"] = { 7, 7, -1, 951 },
			["Rëyy|raden"] = { 5, 9, -69, 877 },
			["Fatmanscoop|raden"] = { 10, 2, 43, 517 },
			["Chotter|pagle"] = { 0, 11, -31, 586 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 811 },
			["Imperïa|pagle"] = { 8, 2, 46, 1075 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 877 },
			["Swlfty|raden"] = { 9, 1, 54, 877 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1081 },
			["Darkferocity|pagle"] = { 6, 3, 87, 889 },
			["Dominis|lei-shen"] = { 4, 5, 89, 749 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 672 },
			["Palalazy|pagle"] = { 5, 4, 35, 789 },
			["Stattic|arugal-au"] = { 8, 1, 25, 836 },
			["Fingrplay|raden"] = { 4, 4, 73, 877 },
			["Hifukface|raden"] = { 7, 1, 58, 1243 },
			["Strikebike|pagle"] = { 4, 4, 67, 1067 },
			["Mikaylaa|raden"] = { 3, 4, -25, 928 },
			["Pablosanchez|raden"] = { 1, 6, -55, 931 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 517 },
			["Cobrä|pagle"] = { 0, 5, -23, 1372 },
			["Cohenx|pagle"] = { 1, 4, -12, 1164 },
			["Jimcramer|raden"] = { 3, 2, 2, 744 },
			["Jujubeanz|raden"] = { 3, 2, 17, 900 },
			["Protmain|raden"] = { 2, 3, -11, 840 },
			["Skrylur|pagle"] = { 0, 5, -23, 1372 },
			["Statticw|arugal-au"] = { 4, 1, 11, 897 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1164 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 751 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 663 },
			["Anytips|pagle"] = { 2, 2, 1, 732 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 731 },
			["Cvs|raden"] = { 4, 0, 60, 1082 },
			["Gelonad|raden"] = { 1, 3, -29, 937 },
			["Hairyarms|raden"] = { 4, 0, 41, 1113 },
			["Maddlexie|pagle"] = { 1, 3, -13, 1057 },
			["Pisch|arugal-au"] = { 3, 1, 38, 653 },
			["Sheerwill|pagle"] = { 1, 3, -13, 1064 },
			["Spongeboby|pagle"] = { 3, 1, 24, 749 },
			["Bdx|raden"] = { 3, 0, 6, 1366 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 1057 },
			["Kelmight|pagle"] = { 1, 2, -10, 1398 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1207 },
			["Mistyxo|raden"] = { 3, 0, 25, 914 },
			["Poixon|pagle"] = { 1, 2, -10, 1398 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 714 },
			["Bobertx|raden"] = { 2, 0, 2, 697 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 1022 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 654 },
			["Lukew|pagle"] = { 2, 0, 28, 714 },
			["Møønzx|galakras"] = { 1, 1, -11, 517 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 633 },
			["Simplebleeds|raden"] = { 1, 1, 16, 1366 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 869 },
			["Sabracadabra|raden"] = { 0, 1, 0, 805 },
			["Soulreap|raden"] = { 0, 1, -6, 1405 },
		},
	},
}

