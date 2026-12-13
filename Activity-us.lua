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
	built = 1797181202,
	builtText = "2026-12-13 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 3, 1, 17, 337 },
			["Lunchmeat|nazgrim"] = { 0, 3, -44, 337 },
			["Møønzx|galakras"] = { 1, 1, -11, 337 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 16, 15, 93, 697 },
			["Roaches|raden"] = { 11, 18, -23, 673 },
			["Zuragoo|pagle"] = { 15, 12, 106, 564 },
			["Bullshööt|galakras"] = { 14, 12, 7, 627 },
			["Gogo|raden"] = { 13, 12, 19, 589 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 586 },
			["Hewters|lei-shen"] = { 6, 14, 111, 517 },
			["Phöoba|pagle"] = { 12, 8, 46, 609 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 692 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 492 },
			["Marathonpro|pagle"] = { 11, 4, 206, 517 },
			["Shiski|raden"] = { 11, 4, 207, 590 },
			["Rëyy|raden"] = { 5, 9, -69, 697 },
			["Dohrow|pagle"] = { 6, 7, -13, 609 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 631 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 697 },
			["Darkferocity|pagle"] = { 6, 3, 87, 709 },
			["Dominis|lei-shen"] = { 4, 5, 89, 570 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 492 },
			["Palalazy|pagle"] = { 5, 4, 35, 609 },
			["Stattic|arugal-au"] = { 8, 1, 25, 656 },
			["Chotter|pagle"] = { 0, 7, -18, 406 },
			["Fingrplay|raden"] = { 3, 4, 54, 697 },
			["Swlfty|raden"] = { 6, 1, 37, 697 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 337 },
			["Jimcramer|raden"] = { 3, 2, 2, 564 },
			["Protmain|raden"] = { 2, 3, -11, 660 },
			["Statticw|arugal-au"] = { 4, 1, 11, 717 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 571 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 483 },
			["Anytips|pagle"] = { 2, 2, 1, 552 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 552 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 337 },
			["Pisch|arugal-au"] = { 3, 1, 38, 473 },
			["Spongeboby|pagle"] = { 3, 1, 24, 569 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 534 },
			["Bobertx|raden"] = { 2, 0, 2, 517 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 474 },
			["Lukew|pagle"] = { 2, 0, 28, 534 },
			["Møønzx|galakras"] = { 1, 1, -11, 337 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 453 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 689 },
			["Sabracadabra|raden"] = { 0, 1, 0, 625 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 673 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 697 },
			["Gogo|raden"] = { 16, 16, 26, 589 },
			["Zuragoo|pagle"] = { 15, 12, 106, 564 },
			["Bullshööt|galakras"] = { 14, 12, 7, 627 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 586 },
			["Statt|arugal-au"] = { 15, 7, 69, 751 },
			["Hewters|lei-shen"] = { 6, 14, 111, 517 },
			["Phöoba|pagle"] = { 12, 8, 46, 609 },
			["Dohrow|pagle"] = { 9, 10, -2, 609 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 692 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 492 },
			["Marathonpro|pagle"] = { 11, 4, 206, 517 },
			["Shiski|raden"] = { 11, 4, 207, 590 },
			["Dankorbs|pagle"] = { 7, 7, 24, 768 },
			["Ivana|galakras"] = { 7, 7, -1, 771 },
			["Rëyy|raden"] = { 5, 9, -69, 697 },
			["Fatmanscoop|raden"] = { 10, 2, 43, 337 },
			["Chotter|pagle"] = { 0, 11, -31, 406 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 631 },
			["Imperïa|pagle"] = { 8, 2, 46, 895 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 697 },
			["Swlfty|raden"] = { 9, 1, 54, 697 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 901 },
			["Darkferocity|pagle"] = { 6, 3, 87, 709 },
			["Dominis|lei-shen"] = { 4, 5, 89, 570 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 492 },
			["Palalazy|pagle"] = { 5, 4, 35, 609 },
			["Stattic|arugal-au"] = { 8, 1, 25, 656 },
			["Fingrplay|raden"] = { 4, 4, 73, 697 },
			["Hifukface|raden"] = { 7, 1, 58, 1063 },
			["Strikebike|pagle"] = { 4, 4, 67, 887 },
			["Tomtwocox|raden"] = { 6, 2, 3, 1391 },
			["Mikaylaa|raden"] = { 3, 4, -25, 748 },
			["Pablosanchez|raden"] = { 1, 6, -55, 751 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 337 },
			["Cobrä|pagle"] = { 0, 5, -23, 1192 },
			["Cohenx|pagle"] = { 1, 4, -12, 984 },
			["Jimcramer|raden"] = { 3, 2, 2, 564 },
			["Jujubeanz|raden"] = { 3, 2, 17, 720 },
			["Protmain|raden"] = { 2, 3, -11, 660 },
			["Skrylur|pagle"] = { 0, 5, -23, 1192 },
			["Statticw|arugal-au"] = { 4, 1, 11, 717 },
			["Tytlefight|pagle"] = { 1, 4, -12, 985 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 571 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 483 },
			["Anytips|pagle"] = { 2, 2, 1, 552 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 552 },
			["Cvs|raden"] = { 4, 0, 60, 902 },
			["Gelonad|raden"] = { 1, 3, -29, 757 },
			["Hairyarms|raden"] = { 4, 0, 41, 933 },
			["Maddlexie|pagle"] = { 1, 3, -13, 877 },
			["Pisch|arugal-au"] = { 3, 1, 38, 473 },
			["Sheerwill|pagle"] = { 1, 3, -13, 884 },
			["Spongeboby|pagle"] = { 3, 1, 24, 569 },
			["Bdx|raden"] = { 3, 0, 6, 1186 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 877 },
			["Kelmight|pagle"] = { 1, 2, -10, 1218 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1027 },
			["Mistyxo|raden"] = { 3, 0, 25, 734 },
			["Poixon|pagle"] = { 1, 2, -10, 1218 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 534 },
			["Bobertx|raden"] = { 2, 0, 2, 517 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 842 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 474 },
			["Lukew|pagle"] = { 2, 0, 28, 534 },
			["Møønzx|galakras"] = { 1, 1, -11, 337 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 453 },
			["Simplebleeds|raden"] = { 1, 1, 16, 1186 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 689 },
			["Sabracadabra|raden"] = { 0, 1, 0, 625 },
			["Soulreap|raden"] = { 0, 1, -6, 1225 },
		},
	},
}

