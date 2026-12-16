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
	built = 1797451186,
	builtText = "2026-12-16 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Steezy|raden"] = { 9, 15, 40, 504 },
			["Nebuboom|nazgrim"] = { 2, 15, -91, 618 },
			["Pzychoze|lei-shen"] = { 5, 12, 106, 466 },
			["Juliuscaesar|pagle"] = { 9, 6, 66, 466 },
			["Statticw|arugal-au"] = { 8, 4, -32, 663 },
			["Bigf|arugal-au"] = { 9, 1, 58, 623 },
			["Jimcramer|raden"] = { 9, 1, 40, 624 },
			["Efekz|immerseus"] = { 6, 2, 45, 695 },
			["Hoo|raden"] = { 2, 6, -19, 701 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 693 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 611 },
			["Reflex|raden"] = { 0, 3, -6, 680 },
			["Statt|arugal-au"] = { 1, 2, 0, 637 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 646 },
			["Notluke|raden"] = { 0, 2, -8, 646 },
			["Drazzuh|pagle"] = { 1, 0, 10, 579 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 618 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 466 },
			["Steezy|raden"] = { 9, 15, 40, 504 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 826 },
			["Reflex|raden"] = { 7, 13, 12, 680 },
			["Atreyuz|galakras"] = { 9, 10, 0, 759 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 785 },
			["Nilio|raden"] = { 9, 9, 71, 735 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 466 },
			["Saintjuan|raden"] = { 12, 4, 66, 790 },
			["Zheani|raden"] = { 8, 8, -29, 756 },
			["Drgspit|pagle"] = { 4, 11, -42, 826 },
			["Averthery|pagle"] = { 7, 7, 33, 872 },
			["Fatguccimane|raden"] = { 10, 4, 133, 795 },
			["Iemon|raden"] = { 10, 4, 94, 795 },
			["Champlock|raden"] = { 8, 5, 6, 981 },
			["Maddlexie|pagle"] = { 11, 2, 130, 788 },
			["Slumpbucks|raden"] = { 6, 7, -36, 904 },
			["Someidiot|raden"] = { 8, 5, 11, 981 },
			["Statticw|arugal-au"] = { 9, 4, -24, 663 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 1046 },
			["Guanyîn|raden"] = { 6, 5, -13, 756 },
			["Headchef|raden"] = { 7, 4, 24, 997 },
			["Nebubanana|raden"] = { 7, 4, 24, 941 },
			["Bigf|arugal-au"] = { 9, 1, 58, 623 },
			["Jimcramer|raden"] = { 9, 1, 40, 624 },
			["Lukesmash|raden"] = { 4, 5, -82, 772 },
			["Magdalenia|pagle"] = { 6, 3, 46, 953 },
			["Natalia|raden"] = { 6, 3, 38, 929 },
			["Slumpfoo|raden"] = { 3, 6, -36, 857 },
			["Efekz|immerseus"] = { 6, 2, 45, 695 },
			["Hoo|raden"] = { 2, 6, -19, 701 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 693 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 737 },
			["Codiplay|pagle"] = { 3, 4, 16, 978 },
			["Trapfiendx|raden"] = { 2, 5, -27, 763 },
			["Chotter|pagle"] = { 0, 6, -14, 906 },
			["Drogon|immerseus"] = { 1, 5, -22, 1023 },
			["Hifukface|raden"] = { 2, 4, -20, 1036 },
			["Reckula|raden"] = { 1, 5, -24, 1002 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 1017 },
			["Washeduptko|raden"] = { 1, 5, -28, 1001 },
			["Fabermors|pagle"] = { 2, 3, 23, 826 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 611 },
			["Hustlehard|pagle"] = { 4, 0, 42, 1029 },
			["Lukew|pagle"] = { 2, 2, -6, 857 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1125 },
			["Plum|raden"] = { 3, 1, 2, 926 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 904 },
			["Woland|raden"] = { 4, 0, 90, 1124 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 832 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1061 },
			["Sponsor|raden"] = { 2, 1, -6, 940 },
			["Statt|arugal-au"] = { 1, 2, 0, 637 },
			["Stattic|arugal-au"] = { 3, 0, 16, 782 },
			["Testndbolwar|raden"] = { 3, 0, 18, 1157 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 646 },
			["Youcutebb|raden"] = { 2, 1, -6, 941 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 837 },
			["Iightz|raden"] = { 2, 0, 15, 899 },
			["Notluke|raden"] = { 0, 2, -8, 646 },
			["Windstorm|raden"] = { 0, 2, -17, 945 },
			["Carnilumen|pagle"] = { 1, 0, 10, 826 },
			["Dartmaul|pagle"] = { 1, 0, 8, 1201 },
			["Drazzuh|pagle"] = { 1, 0, 10, 579 },
			["Eixilddam|pagle"] = { 1, 0, 17, 941 },
			["Forion|galakras"] = { 1, 0, 16, 969 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 1310 },
			["Gigawimpx|raden"] = { 0, 1, -11, 826 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1006 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 1114 },
			["Leddyx|pagle"] = { 0, 1, -1, 1315 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 1174 },
			["Møønzx|galakras"] = { 1, 0, 1, 1006 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1186 },
			["Radendznuts|raden"] = { 1, 0, 7, 1122 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1006 },
		},
	},
}

