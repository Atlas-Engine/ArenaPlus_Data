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
	built = 1797443987,
	builtText = "2026-12-16 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 0, 2, -7, 346 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Steezy|raden"] = { 9, 15, 40, 384 },
			["Pzychoze|lei-shen"] = { 7, 14, 148, 346 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 706 },
			["Reflex|raden"] = { 7, 13, 12, 560 },
			["Atreyuz|galakras"] = { 9, 10, 0, 639 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 665 },
			["Nilio|raden"] = { 9, 9, 71, 615 },
			["Nebuboom|nazgrim"] = { 2, 15, -91, 498 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 346 },
			["Saintjuan|raden"] = { 12, 4, 66, 670 },
			["Fatguccimane|raden"] = { 10, 4, 133, 675 },
			["Iemon|raden"] = { 10, 4, 94, 675 },
			["Maddlexie|pagle"] = { 11, 2, 130, 668 },
			["Statticw|arugal-au"] = { 9, 4, -24, 543 },
			["Drgspit|pagle"] = { 4, 8, -25, 706 },
			["Bigf|arugal-au"] = { 9, 1, 58, 503 },
			["Guanyîn|raden"] = { 5, 5, -19, 636 },
			["Jimcramer|raden"] = { 9, 1, 40, 504 },
			["Zheani|raden"] = { 5, 5, -23, 636 },
			["Lukesmash|raden"] = { 4, 5, -82, 652 },
			["Efekz|immerseus"] = { 6, 2, 45, 575 },
			["Hoo|raden"] = { 2, 6, -19, 581 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 573 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 617 },
			["Trapfiendx|raden"] = { 2, 5, -27, 643 },
			["Fabermors|pagle"] = { 2, 3, 23, 706 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 491 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 712 },
			["Statt|arugal-au"] = { 1, 2, 0, 517 },
			["Stattic|arugal-au"] = { 3, 0, 16, 662 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 526 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 717 },
			["Notluke|raden"] = { 0, 2, -8, 526 },
			["Carnilumen|pagle"] = { 1, 0, 10, 706 },
			["Drazzuh|pagle"] = { 1, 0, 10, 459 },
			["Gigawimpx|raden"] = { 0, 1, -11, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 498 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 346 },
			["Steezy|raden"] = { 9, 15, 40, 384 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 706 },
			["Reflex|raden"] = { 7, 13, 12, 560 },
			["Atreyuz|galakras"] = { 9, 10, 0, 639 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 665 },
			["Nilio|raden"] = { 9, 9, 71, 615 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 346 },
			["Saintjuan|raden"] = { 12, 4, 66, 670 },
			["Zheani|raden"] = { 8, 8, -29, 636 },
			["Drgspit|pagle"] = { 4, 11, -42, 706 },
			["Averthery|pagle"] = { 7, 7, 33, 752 },
			["Fatguccimane|raden"] = { 10, 4, 133, 675 },
			["Iemon|raden"] = { 10, 4, 94, 675 },
			["Champlock|raden"] = { 8, 5, 6, 861 },
			["Maddlexie|pagle"] = { 11, 2, 130, 668 },
			["Slumpbucks|raden"] = { 6, 7, -36, 784 },
			["Someidiot|raden"] = { 8, 5, 11, 861 },
			["Statticw|arugal-au"] = { 9, 4, -24, 543 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 926 },
			["Guanyîn|raden"] = { 6, 5, -13, 636 },
			["Headchef|raden"] = { 7, 4, 24, 877 },
			["Nebubanana|raden"] = { 7, 4, 24, 821 },
			["Bigf|arugal-au"] = { 9, 1, 58, 503 },
			["Jimcramer|raden"] = { 9, 1, 40, 504 },
			["Lukesmash|raden"] = { 4, 5, -82, 652 },
			["Magdalenia|pagle"] = { 6, 3, 46, 833 },
			["Natalia|raden"] = { 6, 3, 38, 809 },
			["Slumpfoo|raden"] = { 3, 6, -36, 737 },
			["Efekz|immerseus"] = { 6, 2, 45, 575 },
			["Hoo|raden"] = { 2, 6, -19, 581 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 573 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 617 },
			["Codiplay|pagle"] = { 3, 4, 16, 858 },
			["Trapfiendx|raden"] = { 2, 5, -27, 643 },
			["Chotter|pagle"] = { 0, 6, -14, 786 },
			["Drogon|immerseus"] = { 1, 5, -22, 903 },
			["Hifukface|raden"] = { 2, 4, -20, 916 },
			["Reckula|raden"] = { 1, 5, -24, 882 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 897 },
			["Washeduptko|raden"] = { 1, 5, -28, 881 },
			["Fabermors|pagle"] = { 2, 3, 23, 706 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 491 },
			["Hustlehard|pagle"] = { 4, 0, 42, 909 },
			["Lukew|pagle"] = { 2, 2, -6, 737 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1005 },
			["Plum|raden"] = { 3, 1, 2, 806 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 784 },
			["Woland|raden"] = { 4, 0, 90, 1004 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 712 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 941 },
			["Sponsor|raden"] = { 2, 1, -6, 820 },
			["Statt|arugal-au"] = { 1, 2, 0, 517 },
			["Stattic|arugal-au"] = { 3, 0, 16, 662 },
			["Testndbolwar|raden"] = { 3, 0, 18, 1037 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 526 },
			["Youcutebb|raden"] = { 2, 1, -6, 822 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 717 },
			["Iightz|raden"] = { 2, 0, 15, 779 },
			["Notluke|raden"] = { 0, 2, -8, 526 },
			["Windstorm|raden"] = { 0, 2, -17, 825 },
			["Carnilumen|pagle"] = { 1, 0, 10, 706 },
			["Dartmaul|pagle"] = { 1, 0, 8, 1081 },
			["Drazzuh|pagle"] = { 1, 0, 10, 459 },
			["Eixilddam|pagle"] = { 1, 0, 17, 821 },
			["Forion|galakras"] = { 1, 0, 16, 849 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 1190 },
			["Gigawimpx|raden"] = { 0, 1, -11, 706 },
			["Hewters|lei-shen"] = { 1, 0, 5, 886 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 994 },
			["Leddyx|pagle"] = { 0, 1, -1, 1195 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 1054 },
			["Møønzx|galakras"] = { 1, 0, 1, 886 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1066 },
			["Radendznuts|raden"] = { 1, 0, 7, 1002 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 886 },
		},
	},
}

