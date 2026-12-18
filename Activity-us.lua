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
	built = 1797623986,
	builtText = "2026-12-18 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Slumpfoo|raden"] = { 3, 6, -14, 560 },
			["Nebupeach|nazgrim"] = { 3, 5, -25, 565 },
			["Gigasimpx|pagle"] = { 2, 4, -7, 705 },
			["Juliuscaesar|pagle"] = { 4, 2, 23, 646 },
			["Questopresto|nazgrim"] = { 2, 4, -12, 704 },
			["Statticw|arugal-au"] = { 3, 3, -26, 617 },
			["Suxatheals|pagle"] = { 2, 4, -5, 646 },
			["Shieldzx|lei-shen"] = { 2, 3, 37, 646 },
			["Jumpercablez|raden"] = { 2, 2, 8, 643 },
			["Fxd|arugal-au"] = { 0, 2, -17, 701 },
			["Nebuboom|nazgrim"] = { 0, 2, -10, 663 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 466 },
			["Statt|arugal-au"] = { 0, 2, -31, 688 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 646 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 593 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 745 },
			["Stealurgirl|raden"] = { 36, 13, 44, 745 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 663 },
			["Bigf|arugal-au"] = { 11, 9, -24, 720 },
			["Dominis|lei-shen"] = { 10, 9, 97, 856 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 826 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 565 },
			["Xandxr|raden"] = { 9, 6, 200, 808 },
			["Atreyuz|galakras"] = { 6, 8, -9, 999 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 999 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 705 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 704 },
			["Ginnette|raden"] = { 6, 6, 56, 858 },
			["Nilio|raden"] = { 5, 7, 14, 808 },
			["Slumpbucks|raden"] = { 2, 10, -55, 899 },
			["Headchef|raden"] = { 5, 6, -31, 984 },
			["Nebubanana|raden"] = { 5, 6, -31, 984 },
			["Pzychoze|lei-shen"] = { 8, 3, 36, 1186 },
			["Daddypompum|raden"] = { 7, 2, 133, 891 },
			["Slumpfoo|raden"] = { 3, 6, -14, 560 },
			["Spongeboby|pagle"] = { 7, 2, 52, 890 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1151 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 938 },
			["Jujubeanz|raden"] = { 3, 5, -2, 969 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 937 },
			["Wongers|raden"] = { 5, 3, 38, 806 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1152 },
			["Boltboy|raden"] = { 3, 4, -12, 1095 },
			["Crapes|pagle"] = { 4, 3, 89, 826 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 867 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1094 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 646 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1093 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1085 },
			["Mondozen|raden"] = { 4, 3, 26, 941 },
			["Nerdster|pagle"] = { 4, 3, 11, 884 },
			["Daburghcuz|pagle"] = { 3, 3, -20, 925 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 796 },
			["Delvina|raden"] = { 2, 4, -17, 859 },
			["Maddlexie|pagle"] = { 4, 2, -13, 1006 },
			["Mekimeij|raden"] = { 3, 3, 0, 774 },
			["Musa|raden"] = { 5, 1, 115, 1085 },
			["Prettigood|raden"] = { 5, 1, 46, 1071 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 646 },
			["Statticw|arugal-au"] = { 3, 3, -26, 617 },
			["Suxatheals|pagle"] = { 2, 4, -5, 646 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 763 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 944 },
			["Whisper|raden"] = { 4, 2, 89, 826 },
			["Xatica|pagle"] = { 4, 1, 28, 1105 },
			["Xatyka|pagle"] = { 2, 3, -8, 1047 },
			["Compassiion|raden"] = { 3, 1, 28, 968 },
			["Jumpercablez|raden"] = { 2, 2, 8, 643 },
			["Kamikylol|pagle"] = { 0, 4, -31, 805 },
			["Chotter|pagle"] = { 0, 3, -3, 952 },
			["Saintjuan|raden"] = { 1, 2, -12, 1104 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 720 },
			["Volcoom|pagle"] = { 0, 3, -6, 1223 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 868 },
			["Bllackrat|raden"] = { 1, 1, 18, 941 },
			["Codiplay|pagle"] = { 0, 2, -23, 826 },
			["Fxd|arugal-au"] = { 0, 2, -17, 701 },
			["Huntardspec|raden"] = { 1, 1, 10, 842 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 466 },
			["Statt|arugal-au"] = { 0, 2, -31, 688 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 862 },
			["Çøld|pagle"] = { 1, 0, 24, 1151 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 646 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1186 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1150 },
			["Nazmirr|pagle"] = { 0, 1, -9, 756 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 593 },
		},
	},
}

