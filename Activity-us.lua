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
	built = 1797184805,
	builtText = "2026-12-13 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 7, 96, 625 },
			["Bullshööt|galakras"] = { 10, 7, 36, 687 },
			["Gogo|raden"] = { 7, 8, -6, 649 },
			["Paulmanafort|pagle"] = { 7, 8, -15, 646 },
			["Hewters|lei-shen"] = { 5, 9, 97, 577 },
			["Marathonpro|pagle"] = { 10, 4, 187, 577 },
			["Shiski|raden"] = { 10, 4, 188, 650 },
			["Chiokeme|arugal-au"] = { 9, 3, 5, 552 },
			["Dominis|lei-shen"] = { 4, 5, 89, 630 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 552 },
			["Palalazy|pagle"] = { 4, 3, 35, 669 },
			["Stattic|arugal-au"] = { 7, 0, 36, 716 },
			["Dohrow|pagle"] = { 2, 4, -22, 669 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 397 },
			["Chotter|pagle"] = { 0, 5, -11, 466 },
			["Gaylordzz|benediction"] = { 1, 4, -22, 691 },
			["Jimcramer|raden"] = { 3, 2, 2, 624 },
			["Phöoba|pagle"] = { 4, 1, 37, 669 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 543 },
			["Anytips|pagle"] = { 2, 2, 1, 612 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 612 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 397 },
			["Pisch|arugal-au"] = { 3, 1, 38, 533 },
			["Spongeboby|pagle"] = { 3, 1, 24, 629 },
			["Xntrixxs|arugal-au"] = { 1, 3, -56, 631 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 594 },
			["Bobertx|raden"] = { 2, 0, 2, 577 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 534 },
			["Lukew|pagle"] = { 2, 0, 28, 594 },
			["Møønzx|galakras"] = { 1, 1, -11, 397 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 513 },
			["Protmain|raden"] = { 0, 1, -10, 720 },
			["Sabracadabra|raden"] = { 0, 1, 0, 685 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 733 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 757 },
			["Gogo|raden"] = { 16, 16, 26, 649 },
			["Zuragoo|pagle"] = { 15, 12, 106, 625 },
			["Bullshööt|galakras"] = { 14, 12, 7, 687 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 646 },
			["Statt|arugal-au"] = { 15, 7, 69, 811 },
			["Hewters|lei-shen"] = { 6, 14, 111, 577 },
			["Phöoba|pagle"] = { 12, 8, 46, 669 },
			["Dohrow|pagle"] = { 9, 10, -2, 669 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 752 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 552 },
			["Marathonpro|pagle"] = { 11, 4, 206, 577 },
			["Shiski|raden"] = { 11, 4, 207, 650 },
			["Dankorbs|pagle"] = { 7, 7, 24, 828 },
			["Ivana|galakras"] = { 7, 7, -1, 832 },
			["Rëyy|raden"] = { 5, 9, -69, 757 },
			["Fatmanscoop|raden"] = { 10, 2, 43, 397 },
			["Chotter|pagle"] = { 0, 11, -31, 466 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 691 },
			["Imperïa|pagle"] = { 8, 2, 46, 955 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 757 },
			["Swlfty|raden"] = { 9, 1, 54, 757 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 961 },
			["Darkferocity|pagle"] = { 6, 3, 87, 769 },
			["Dominis|lei-shen"] = { 4, 5, 89, 630 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 552 },
			["Palalazy|pagle"] = { 5, 4, 35, 669 },
			["Stattic|arugal-au"] = { 8, 1, 25, 716 },
			["Fingrplay|raden"] = { 4, 4, 73, 757 },
			["Hifukface|raden"] = { 7, 1, 58, 1123 },
			["Strikebike|pagle"] = { 4, 4, 67, 947 },
			["Mikaylaa|raden"] = { 3, 4, -25, 808 },
			["Pablosanchez|raden"] = { 1, 6, -55, 811 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 397 },
			["Cobrä|pagle"] = { 0, 5, -23, 1252 },
			["Cohenx|pagle"] = { 1, 4, -12, 1044 },
			["Jimcramer|raden"] = { 3, 2, 2, 624 },
			["Jujubeanz|raden"] = { 3, 2, 17, 780 },
			["Protmain|raden"] = { 2, 3, -11, 720 },
			["Skrylur|pagle"] = { 0, 5, -23, 1252 },
			["Statticw|arugal-au"] = { 4, 1, 11, 777 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1045 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 631 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 543 },
			["Anytips|pagle"] = { 2, 2, 1, 612 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 612 },
			["Cvs|raden"] = { 4, 0, 60, 962 },
			["Gelonad|raden"] = { 1, 3, -29, 817 },
			["Hairyarms|raden"] = { 4, 0, 41, 993 },
			["Maddlexie|pagle"] = { 1, 3, -13, 937 },
			["Pisch|arugal-au"] = { 3, 1, 38, 533 },
			["Sheerwill|pagle"] = { 1, 3, -13, 944 },
			["Spongeboby|pagle"] = { 3, 1, 24, 629 },
			["Bdx|raden"] = { 3, 0, 6, 1246 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 937 },
			["Kelmight|pagle"] = { 1, 2, -10, 1278 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1087 },
			["Mistyxo|raden"] = { 3, 0, 25, 794 },
			["Poixon|pagle"] = { 1, 2, -10, 1278 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 594 },
			["Bobertx|raden"] = { 2, 0, 2, 577 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 902 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 534 },
			["Lukew|pagle"] = { 2, 0, 28, 594 },
			["Møønzx|galakras"] = { 1, 1, -11, 397 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 513 },
			["Simplebleeds|raden"] = { 1, 1, 16, 1246 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 749 },
			["Sabracadabra|raden"] = { 0, 1, 0, 685 },
			["Soulreap|raden"] = { 0, 1, -6, 1285 },
		},
	},
}

