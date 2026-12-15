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
	built = 1797375604,
	builtText = "2026-12-15 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ganggangg|immerseus"] = { 0, 1, -1, 51 },
			["Leddyx|pagle"] = { 0, 1, -1, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ganggangg|immerseus"] = { 0, 1, -1, 51 },
			["Leddyx|pagle"] = { 0, 1, -1, 56 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ganggangg|immerseus"] = { 0, 1, -1, 51 },
			["Leddyx|pagle"] = { 0, 1, -1, 56 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 9, 0, 517 },
			["Skeletonzx|galakras"] = { 5, 0, 10, 697 },
			["Juliuscaesar|pagle"] = { 2, 1, 40, 697 },
			["Møønzx|galakras"] = { 2, 0, 4, 697 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 697 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 51 },
			["Leddyx|pagle"] = { 0, 1, -1, 56 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 883 },
			["Stealurgirl|raden"] = { 27, 18, 24, 882 },
			["Jimcramer|raden"] = { 16, 17, -17, 796 },
			["Nurfmedk|raden"] = { 19, 14, 16, 857 },
			["Reckology|raden"] = { 19, 14, 52, 857 },
			["Bigf|arugal-au"] = { 13, 11, 165, 844 },
			["Spongethroby|pagle"] = { 9, 13, -30, 971 },
			["Drogon|immerseus"] = { 12, 9, 55, 1015 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 697 },
			["Statticw|arugal-au"] = { 12, 9, 14, 852 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 1014 },
			["Lukew|pagle"] = { 7, 13, -53, 979 },
			["Slumpfoo|raden"] = { 7, 13, -32, 980 },
			["Røach|raden"] = { 9, 9, 20, 972 },
			["Pablosanchez|raden"] = { 4, 10, -101, 1073 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 1026 },
			["Çlix|pagle"] = { 6, 6, 38, 1026 },
			["Mondozen|raden"] = { 4, 8, -24, 1077 },
			["Omnixide|raden"] = { 4, 8, -9, 1057 },
			["Anytips|pagle"] = { 5, 6, -12, 956 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 958 },
			["Reckington|raden"] = { 11, 0, 44, 822 },
			["Tortaslayer|raden"] = { 11, 0, 54, 821 },
			["Bamboi|pagle"] = { 6, 4, 11, 1120 },
			["Sponsor|raden"] = { 8, 2, 25, 1091 },
			["Verbzy|raden"] = { 6, 4, 92, 1121 },
			["Youcutebb|raden"] = { 8, 2, 30, 1091 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 517 },
			["Slumpbucks|raden"] = { 5, 4, 12, 1001 },
			["Spongeboby|pagle"] = { 3, 6, -24, 1088 },
			["Champmage|raden"] = { 4, 4, -28, 1227 },
			["Rockmejalala|nazgrim"] = { 3, 5, 4, 877 },
			["Saintarmor|pagle"] = { 4, 4, 24, 877 },
			["Drgspit|pagle"] = { 3, 4, 17, 1160 },
			["Saintjuan|raden"] = { 2, 5, -15, 1057 },
			["Theweave|raden"] = { 3, 4, -36, 1015 },
			["Windstorm|raden"] = { 2, 5, -44, 1140 },
			["Chotter|pagle"] = { 3, 3, 41, 918 },
			["Deathundeath|pagle"] = { 2, 4, 18, 935 },
			["Defeated|raden"] = { 3, 3, -11, 1057 },
			["Menotsmart|raden"] = { 3, 3, 51, 1072 },
			["Skeletonzx|galakras"] = { 6, 0, 15, 697 },
			["Guanyîn|raden"] = { 1, 4, -26, 842 },
			["Huntardspec|raden"] = { 2, 3, 14, 1008 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1194 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 1143 },
			["Radendznuts|raden"] = { 1, 4, -23, 840 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 1080 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 1021 },
			["Roach|raden"] = { 0, 4, -38, 1060 },
			["Carnilumen|pagle"] = { 3, 0, 32, 1057 },
			["Ganggangg|immerseus"] = { 2, 1, 27, 51 },
			["Leddyx|pagle"] = { 2, 1, 25, 56 },
			["Plum|raden"] = { 2, 1, 10, 1084 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 1007 },
			["Cornflakes|raden"] = { 0, 2, 0, 1142 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1317 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1237 },
			["Magdalenia|pagle"] = { 0, 2, -23, 1143 },
			["Møønzx|galakras"] = { 2, 0, 4, 697 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 697 },
			["Slumplord|raden"] = { 0, 2, -12, 909 },
			["Stattic|arugal-au"] = { 2, 0, 19, 1003 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1237 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 877 },
			["Champlock|raden"] = { 0, 1, -10, 1016 },
			["Chumpele|raden"] = { 0, 1, -11, 1076 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1237 },
			["Hifukface|raden"] = { 1, 0, 5, 1352 },
		},
	},
}

