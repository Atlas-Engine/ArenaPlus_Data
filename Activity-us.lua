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
	built = 1797188416,
	builtText = "2026-12-13 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 7, 96, 685 },
			["Gogo|raden"] = { 7, 8, -6, 709 },
			["Paulmanafort|pagle"] = { 7, 8, -15, 706 },
			["Hewters|lei-shen"] = { 5, 9, 97, 637 },
			["Marathonpro|pagle"] = { 10, 4, 187, 637 },
			["Shiski|raden"] = { 10, 4, 188, 711 },
			["Dominis|lei-shen"] = { 4, 5, 89, 690 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 612 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 457 },
			["Chiokeme|arugal-au"] = { 2, 3, -40, 612 },
			["Jimcramer|raden"] = { 3, 2, 2, 685 },
			["Anytips|pagle"] = { 2, 2, 1, 672 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 672 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 457 },
			["Pisch|arugal-au"] = { 3, 1, 38, 593 },
			["Spongeboby|pagle"] = { 3, 1, 24, 689 },
			["Xntrixxs|arugal-au"] = { 1, 3, -56, 691 },
			["Absolutzero|nazgrim"] = { 1, 1, -3, 604 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 654 },
			["Bobertx|raden"] = { 2, 0, 2, 637 },
			["Chotter|pagle"] = { 0, 2, -5, 526 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 594 },
			["Lukew|pagle"] = { 2, 0, 28, 654 },
			["Møønzx|galakras"] = { 1, 1, -11, 457 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 574 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 793 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 817 },
			["Gogo|raden"] = { 16, 16, 26, 709 },
			["Zuragoo|pagle"] = { 15, 12, 106, 685 },
			["Bullshööt|galakras"] = { 14, 12, 7, 747 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 706 },
			["Statt|arugal-au"] = { 15, 7, 69, 871 },
			["Hewters|lei-shen"] = { 6, 14, 111, 637 },
			["Phöoba|pagle"] = { 12, 8, 46, 729 },
			["Dohrow|pagle"] = { 9, 10, -2, 730 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 812 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 612 },
			["Marathonpro|pagle"] = { 11, 4, 206, 637 },
			["Shiski|raden"] = { 11, 4, 207, 711 },
			["Dankorbs|pagle"] = { 7, 7, 24, 888 },
			["Ivana|galakras"] = { 7, 7, -1, 892 },
			["Rëyy|raden"] = { 5, 9, -69, 817 },
			["Fatmanscoop|raden"] = { 10, 2, 43, 457 },
			["Chotter|pagle"] = { 0, 11, -31, 526 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 752 },
			["Imperïa|pagle"] = { 8, 2, 46, 1015 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 817 },
			["Swlfty|raden"] = { 9, 1, 54, 817 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1021 },
			["Darkferocity|pagle"] = { 6, 3, 87, 829 },
			["Dominis|lei-shen"] = { 4, 5, 89, 690 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 612 },
			["Palalazy|pagle"] = { 5, 4, 35, 729 },
			["Stattic|arugal-au"] = { 8, 1, 25, 776 },
			["Fingrplay|raden"] = { 4, 4, 73, 817 },
			["Hifukface|raden"] = { 7, 1, 58, 1183 },
			["Strikebike|pagle"] = { 4, 4, 67, 1007 },
			["Mikaylaa|raden"] = { 3, 4, -25, 868 },
			["Pablosanchez|raden"] = { 1, 6, -55, 871 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 457 },
			["Cobrä|pagle"] = { 0, 5, -23, 1312 },
			["Cohenx|pagle"] = { 1, 4, -12, 1104 },
			["Jimcramer|raden"] = { 3, 2, 2, 685 },
			["Jujubeanz|raden"] = { 3, 2, 17, 841 },
			["Protmain|raden"] = { 2, 3, -11, 780 },
			["Skrylur|pagle"] = { 0, 5, -23, 1312 },
			["Statticw|arugal-au"] = { 4, 1, 11, 837 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1105 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 691 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 604 },
			["Anytips|pagle"] = { 2, 2, 1, 672 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 672 },
			["Cvs|raden"] = { 4, 0, 60, 1023 },
			["Gelonad|raden"] = { 1, 3, -29, 877 },
			["Hairyarms|raden"] = { 4, 0, 41, 1054 },
			["Maddlexie|pagle"] = { 1, 3, -13, 997 },
			["Pisch|arugal-au"] = { 3, 1, 38, 593 },
			["Sheerwill|pagle"] = { 1, 3, -13, 1004 },
			["Spongeboby|pagle"] = { 3, 1, 24, 689 },
			["Bdx|raden"] = { 3, 0, 6, 1306 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 997 },
			["Kelmight|pagle"] = { 1, 2, -10, 1338 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1147 },
			["Mistyxo|raden"] = { 3, 0, 25, 854 },
			["Poixon|pagle"] = { 1, 2, -10, 1338 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 654 },
			["Bobertx|raden"] = { 2, 0, 2, 637 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 962 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 594 },
			["Lukew|pagle"] = { 2, 0, 28, 654 },
			["Møønzx|galakras"] = { 1, 1, -11, 457 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 574 },
			["Simplebleeds|raden"] = { 1, 1, 16, 1306 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 810 },
			["Sabracadabra|raden"] = { 0, 1, 0, 745 },
			["Soulreap|raden"] = { 0, 1, -6, 1345 },
		},
	},
}

