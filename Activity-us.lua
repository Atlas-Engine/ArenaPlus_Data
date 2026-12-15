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
	built = 1797364790,
	builtText = "2026-12-15 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 2, 0, 337 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 13, 11, 14, 616 },
			["Musician|raden"] = { 12, 8, 19, 703 },
			["Stealurgirl|raden"] = { 12, 8, 19, 702 },
			["Bigf|arugal-au"] = { 10, 9, 112, 664 },
			["Juliuscaesar|pagle"] = { 10, 9, 190, 517 },
			["Statticw|arugal-au"] = { 7, 9, -43, 672 },
			["Nurfmedk|raden"] = { 8, 7, -6, 676 },
			["Reckology|raden"] = { 8, 7, 6, 676 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 337 },
			["Guanyîn|raden"] = { 1, 4, -26, 661 },
			["Radendznuts|raden"] = { 1, 4, -23, 659 },
			["Skeletonzx|galakras"] = { 5, 0, 10, 517 },
			["Rockmejalala|nazgrim"] = { 0, 3, -6, 697 },
			["Møønzx|galakras"] = { 2, 0, 4, 517 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 517 },
			["Saintarmor|pagle"] = { 0, 2, -6, 697 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 697 },
			["Reckington|raden"] = { 1, 0, 3, 642 },
			["Tortaslayer|raden"] = { 1, 0, 4, 641 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 703 },
			["Stealurgirl|raden"] = { 27, 18, 24, 702 },
			["Jimcramer|raden"] = { 16, 17, -17, 616 },
			["Nurfmedk|raden"] = { 19, 14, 16, 676 },
			["Reckology|raden"] = { 19, 14, 52, 676 },
			["Bigf|arugal-au"] = { 13, 11, 165, 664 },
			["Spongethroby|pagle"] = { 9, 13, -30, 791 },
			["Drogon|immerseus"] = { 12, 9, 55, 835 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 517 },
			["Statticw|arugal-au"] = { 12, 9, 14, 672 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 833 },
			["Lukew|pagle"] = { 7, 13, -53, 799 },
			["Slumpfoo|raden"] = { 7, 13, -32, 800 },
			["Røach|raden"] = { 9, 9, 20, 792 },
			["Pablosanchez|raden"] = { 4, 10, -101, 893 },
			["Skeletonzx|galakras"] = { 14, 0, 43, 517 },
			["Saintarmor|pagle"] = { 7, 6, 16, 697 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 846 },
			["Çlix|pagle"] = { 6, 6, 38, 845 },
			["Mondozen|raden"] = { 4, 8, -24, 897 },
			["Omnixide|raden"] = { 4, 8, -9, 877 },
			["Anytips|pagle"] = { 5, 6, -12, 775 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 778 },
			["Reckington|raden"] = { 11, 0, 44, 642 },
			["Tortaslayer|raden"] = { 11, 0, 54, 641 },
			["Bamboi|pagle"] = { 6, 4, 11, 939 },
			["Sponsor|raden"] = { 8, 2, 25, 911 },
			["Verbzy|raden"] = { 6, 4, 92, 940 },
			["Youcutebb|raden"] = { 8, 2, 30, 911 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 337 },
			["Slumpbucks|raden"] = { 5, 4, 12, 821 },
			["Spongeboby|pagle"] = { 3, 6, -24, 908 },
			["Champmage|raden"] = { 4, 4, -28, 1047 },
			["Nazmirr|pagle"] = { 4, 4, -8, 1272 },
			["Rockmejalala|nazgrim"] = { 3, 5, 4, 697 },
			["Drgspit|pagle"] = { 3, 4, 17, 980 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 1435 },
			["Saintjuan|raden"] = { 2, 5, -15, 877 },
			["Theweave|raden"] = { 3, 4, -36, 835 },
			["Windstorm|raden"] = { 2, 5, -44, 960 },
			["Chotter|pagle"] = { 3, 3, 41, 738 },
			["Deathundeath|pagle"] = { 2, 4, 18, 754 },
			["Defeated|raden"] = { 3, 3, -11, 877 },
			["Menotsmart|raden"] = { 3, 3, 51, 892 },
			["Guanyîn|raden"] = { 1, 4, -26, 661 },
			["Huntardspec|raden"] = { 2, 3, 14, 828 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1014 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 962 },
			["Radendznuts|raden"] = { 1, 4, -23, 659 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 900 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 840 },
			["Roach|raden"] = { 0, 4, -38, 880 },
			["Carnilumen|pagle"] = { 3, 0, 32, 877 },
			["Plum|raden"] = { 2, 1, 10, 904 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 827 },
			["Cornflakes|raden"] = { 0, 2, 0, 962 },
			["Ganggangg|immerseus"] = { 2, 0, 28, 877 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1137 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1057 },
			["Leddyx|pagle"] = { 2, 0, 26, 877 },
			["Magdalenia|pagle"] = { 0, 2, -23, 962 },
			["Møønzx|galakras"] = { 2, 0, 4, 517 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 517 },
			["Slumplord|raden"] = { 0, 2, -12, 729 },
			["Stattic|arugal-au"] = { 2, 0, 19, 822 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1057 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 697 },
			["Champlock|raden"] = { 0, 1, -10, 836 },
			["Chumpele|raden"] = { 0, 1, -11, 895 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1057 },
			["Hifukface|raden"] = { 1, 0, 5, 1171 },
		},
	},
}

