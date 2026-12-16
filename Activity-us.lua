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
	built = 1797447587,
	builtText = "2026-12-16 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Steezy|raden"] = { 9, 15, 40, 444 },
			["Nilio|raden"] = { 9, 9, 71, 675 },
			["Reflex|raden"] = { 5, 13, -12, 620 },
			["Nebuboom|nazgrim"] = { 2, 15, -91, 558 },
			["Pzychoze|lei-shen"] = { 5, 12, 106, 406 },
			["Juliuscaesar|pagle"] = { 9, 6, 66, 406 },
			["Statticw|arugal-au"] = { 8, 4, -32, 603 },
			["Bigf|arugal-au"] = { 9, 1, 58, 563 },
			["Jimcramer|raden"] = { 9, 1, 40, 564 },
			["Lukesmash|raden"] = { 4, 5, -82, 712 },
			["Efekz|immerseus"] = { 6, 2, 45, 635 },
			["Hoo|raden"] = { 2, 6, -19, 641 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 633 },
			["Guanyîn|raden"] = { 4, 3, -5, 696 },
			["Questopresto|nazgrim"] = { 2, 5, -20, 677 },
			["Trapfiendx|raden"] = { 2, 5, -27, 703 },
			["Zheani|raden"] = { 4, 3, -7, 696 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 551 },
			["Atreyuz|galakras"] = { 2, 1, 21, 699 },
			["Statt|arugal-au"] = { 1, 2, 0, 577 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 586 },
			["Notluke|raden"] = { 0, 2, -8, 586 },
			["Drazzuh|pagle"] = { 1, 0, 10, 519 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 558 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 406 },
			["Steezy|raden"] = { 9, 15, 40, 444 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 766 },
			["Reflex|raden"] = { 7, 13, 12, 620 },
			["Atreyuz|galakras"] = { 9, 10, 0, 699 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 725 },
			["Nilio|raden"] = { 9, 9, 71, 675 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 406 },
			["Saintjuan|raden"] = { 12, 4, 66, 730 },
			["Zheani|raden"] = { 8, 8, -29, 696 },
			["Drgspit|pagle"] = { 4, 11, -42, 766 },
			["Averthery|pagle"] = { 7, 7, 33, 812 },
			["Fatguccimane|raden"] = { 10, 4, 133, 735 },
			["Iemon|raden"] = { 10, 4, 94, 735 },
			["Champlock|raden"] = { 8, 5, 6, 921 },
			["Maddlexie|pagle"] = { 11, 2, 130, 728 },
			["Slumpbucks|raden"] = { 6, 7, -36, 844 },
			["Someidiot|raden"] = { 8, 5, 11, 921 },
			["Statticw|arugal-au"] = { 9, 4, -24, 603 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 986 },
			["Guanyîn|raden"] = { 6, 5, -13, 696 },
			["Headchef|raden"] = { 7, 4, 24, 937 },
			["Nebubanana|raden"] = { 7, 4, 24, 881 },
			["Bigf|arugal-au"] = { 9, 1, 58, 563 },
			["Jimcramer|raden"] = { 9, 1, 40, 564 },
			["Lukesmash|raden"] = { 4, 5, -82, 712 },
			["Magdalenia|pagle"] = { 6, 3, 46, 893 },
			["Natalia|raden"] = { 6, 3, 38, 869 },
			["Slumpfoo|raden"] = { 3, 6, -36, 797 },
			["Efekz|immerseus"] = { 6, 2, 45, 635 },
			["Hoo|raden"] = { 2, 6, -19, 641 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 633 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 677 },
			["Codiplay|pagle"] = { 3, 4, 16, 918 },
			["Trapfiendx|raden"] = { 2, 5, -27, 703 },
			["Chotter|pagle"] = { 0, 6, -14, 846 },
			["Drogon|immerseus"] = { 1, 5, -22, 963 },
			["Hifukface|raden"] = { 2, 4, -20, 976 },
			["Reckula|raden"] = { 1, 5, -24, 942 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 957 },
			["Washeduptko|raden"] = { 1, 5, -28, 941 },
			["Fabermors|pagle"] = { 2, 3, 23, 766 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 551 },
			["Hustlehard|pagle"] = { 4, 0, 42, 969 },
			["Lukew|pagle"] = { 2, 2, -6, 797 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1065 },
			["Plum|raden"] = { 3, 1, 2, 866 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 844 },
			["Woland|raden"] = { 4, 0, 90, 1064 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 772 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1001 },
			["Sponsor|raden"] = { 2, 1, -6, 880 },
			["Statt|arugal-au"] = { 1, 2, 0, 577 },
			["Stattic|arugal-au"] = { 3, 0, 16, 722 },
			["Testndbolwar|raden"] = { 3, 0, 18, 1097 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 586 },
			["Youcutebb|raden"] = { 2, 1, -6, 882 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 777 },
			["Iightz|raden"] = { 2, 0, 15, 839 },
			["Notluke|raden"] = { 0, 2, -8, 586 },
			["Windstorm|raden"] = { 0, 2, -17, 885 },
			["Carnilumen|pagle"] = { 1, 0, 10, 766 },
			["Dartmaul|pagle"] = { 1, 0, 8, 1141 },
			["Drazzuh|pagle"] = { 1, 0, 10, 519 },
			["Eixilddam|pagle"] = { 1, 0, 17, 881 },
			["Forion|galakras"] = { 1, 0, 16, 909 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 1250 },
			["Gigawimpx|raden"] = { 0, 1, -11, 766 },
			["Hewters|lei-shen"] = { 1, 0, 5, 946 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 1054 },
			["Leddyx|pagle"] = { 0, 1, -1, 1255 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 1114 },
			["Møønzx|galakras"] = { 1, 0, 1, 946 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1126 },
			["Radendznuts|raden"] = { 1, 0, 7, 1062 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 946 },
		},
	},
}

