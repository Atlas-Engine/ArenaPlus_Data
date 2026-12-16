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
	built = 1797440386,
	builtText = "2026-12-16 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Steezy|raden"] = { 0, 4, -30, 324 },
			["Juliuscaesar|pagle"] = { 0, 2, -7, 286 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Steezy|raden"] = { 9, 15, 40, 324 },
			["Nebuboom|nazgrim"] = { 4, 17, -106, 438 },
			["Pzychoze|lei-shen"] = { 7, 14, 148, 286 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 646 },
			["Reflex|raden"] = { 7, 13, 12, 500 },
			["Atreyuz|galakras"] = { 9, 10, 0, 579 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 605 },
			["Nilio|raden"] = { 9, 9, 71, 555 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 286 },
			["Saintjuan|raden"] = { 12, 4, 66, 610 },
			["Averthery|pagle"] = { 7, 7, 33, 692 },
			["Fatguccimane|raden"] = { 10, 4, 133, 615 },
			["Iemon|raden"] = { 10, 4, 94, 615 },
			["Maddlexie|pagle"] = { 11, 2, 130, 608 },
			["Statticw|arugal-au"] = { 9, 4, -24, 483 },
			["Drgspit|pagle"] = { 4, 8, -25, 646 },
			["Bigf|arugal-au"] = { 9, 1, 58, 443 },
			["Guanyîn|raden"] = { 5, 5, -19, 576 },
			["Jimcramer|raden"] = { 9, 1, 40, 444 },
			["Zheani|raden"] = { 5, 5, -23, 576 },
			["Lukesmash|raden"] = { 4, 5, -82, 592 },
			["Efekz|immerseus"] = { 6, 2, 45, 515 },
			["Hoo|raden"] = { 2, 6, -19, 521 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 513 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 557 },
			["Trapfiendx|raden"] = { 2, 5, -27, 583 },
			["Fabermors|pagle"] = { 2, 3, 23, 646 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 431 },
			["Lukew|pagle"] = { 2, 2, -6, 677 },
			["Slumpfoo|raden"] = { 2, 2, 1, 677 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 652 },
			["Statt|arugal-au"] = { 1, 2, 0, 457 },
			["Stattic|arugal-au"] = { 3, 0, 16, 602 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 466 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 657 },
			["Iightz|raden"] = { 2, 0, 15, 719 },
			["Notluke|raden"] = { 0, 2, -8, 466 },
			["Carnilumen|pagle"] = { 1, 0, 10, 646 },
			["Drazzuh|pagle"] = { 1, 0, 10, 399 },
			["Gigawimpx|raden"] = { 0, 1, -11, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 438 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 286 },
			["Steezy|raden"] = { 9, 15, 40, 324 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 646 },
			["Reflex|raden"] = { 7, 13, 12, 500 },
			["Atreyuz|galakras"] = { 9, 10, 0, 579 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 605 },
			["Nilio|raden"] = { 9, 9, 71, 555 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 286 },
			["Saintjuan|raden"] = { 12, 4, 66, 610 },
			["Zheani|raden"] = { 8, 8, -29, 576 },
			["Drgspit|pagle"] = { 4, 11, -42, 646 },
			["Averthery|pagle"] = { 7, 7, 33, 692 },
			["Fatguccimane|raden"] = { 10, 4, 133, 615 },
			["Iemon|raden"] = { 10, 4, 94, 615 },
			["Champlock|raden"] = { 8, 5, 6, 801 },
			["Maddlexie|pagle"] = { 11, 2, 130, 608 },
			["Slumpbucks|raden"] = { 6, 7, -36, 724 },
			["Someidiot|raden"] = { 8, 5, 11, 801 },
			["Statticw|arugal-au"] = { 9, 4, -24, 483 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 866 },
			["Guanyîn|raden"] = { 6, 5, -13, 576 },
			["Headchef|raden"] = { 7, 4, 24, 817 },
			["Nebubanana|raden"] = { 7, 4, 24, 761 },
			["Bigf|arugal-au"] = { 9, 1, 58, 443 },
			["Jimcramer|raden"] = { 9, 1, 40, 444 },
			["Lukesmash|raden"] = { 4, 5, -82, 592 },
			["Magdalenia|pagle"] = { 6, 3, 46, 773 },
			["Natalia|raden"] = { 6, 3, 38, 749 },
			["Slumpfoo|raden"] = { 3, 6, -36, 677 },
			["Efekz|immerseus"] = { 6, 2, 45, 515 },
			["Hoo|raden"] = { 2, 6, -19, 521 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 513 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 557 },
			["Codiplay|pagle"] = { 3, 4, 16, 798 },
			["Trapfiendx|raden"] = { 2, 5, -27, 583 },
			["Chotter|pagle"] = { 0, 6, -14, 726 },
			["Drogon|immerseus"] = { 1, 5, -22, 843 },
			["Hifukface|raden"] = { 2, 4, -20, 856 },
			["Reckula|raden"] = { 1, 5, -24, 822 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 837 },
			["Washeduptko|raden"] = { 1, 5, -28, 821 },
			["Fabermors|pagle"] = { 2, 3, 23, 646 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 431 },
			["Hustlehard|pagle"] = { 4, 0, 42, 849 },
			["Lukew|pagle"] = { 2, 2, -6, 677 },
			["Nattypriest|pagle"] = { 4, 0, 39, 945 },
			["Plum|raden"] = { 3, 1, 2, 746 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 724 },
			["Woland|raden"] = { 4, 0, 90, 944 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 652 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 881 },
			["Sponsor|raden"] = { 2, 1, -6, 760 },
			["Statt|arugal-au"] = { 1, 2, 0, 457 },
			["Stattic|arugal-au"] = { 3, 0, 16, 602 },
			["Testndbolwar|raden"] = { 3, 0, 18, 977 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 466 },
			["Youcutebb|raden"] = { 2, 1, -6, 761 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 657 },
			["Iightz|raden"] = { 2, 0, 15, 719 },
			["Notluke|raden"] = { 0, 2, -8, 466 },
			["Windstorm|raden"] = { 0, 2, -17, 765 },
			["Carnilumen|pagle"] = { 1, 0, 10, 646 },
			["Dartmaul|pagle"] = { 1, 0, 8, 1021 },
			["Drazzuh|pagle"] = { 1, 0, 10, 399 },
			["Eixilddam|pagle"] = { 1, 0, 17, 761 },
			["Forion|galakras"] = { 1, 0, 16, 789 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 1130 },
			["Gigawimpx|raden"] = { 0, 1, -11, 646 },
			["Hewters|lei-shen"] = { 1, 0, 5, 826 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 934 },
			["Leddyx|pagle"] = { 0, 1, -1, 1135 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 994 },
			["Møønzx|galakras"] = { 1, 0, 1, 826 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1006 },
			["Radendznuts|raden"] = { 1, 0, 7, 942 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 826 },
		},
	},
}

