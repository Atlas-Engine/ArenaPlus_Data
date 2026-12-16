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
	built = 1797379188,
	builtText = "2026-12-15 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ganggangg|immerseus"] = { 0, 1, -1, 110 },
			["Leddyx|pagle"] = { 0, 1, -1, 115 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ganggangg|immerseus"] = { 0, 1, -1, 110 },
			["Leddyx|pagle"] = { 0, 1, -1, 115 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 2, 0, 577 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 110 },
			["Leddyx|pagle"] = { 0, 1, -1, 115 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 943 },
			["Stealurgirl|raden"] = { 27, 18, 24, 942 },
			["Jimcramer|raden"] = { 16, 17, -17, 856 },
			["Nurfmedk|raden"] = { 19, 14, 16, 916 },
			["Reckology|raden"] = { 19, 14, 52, 916 },
			["Bigf|arugal-au"] = { 13, 11, 165, 903 },
			["Spongethroby|pagle"] = { 9, 13, -30, 1031 },
			["Drogon|immerseus"] = { 12, 9, 55, 1075 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 757 },
			["Statticw|arugal-au"] = { 12, 9, 14, 912 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 1073 },
			["Lukew|pagle"] = { 7, 13, -53, 1039 },
			["Slumpfoo|raden"] = { 7, 13, -32, 1040 },
			["Røach|raden"] = { 9, 9, 20, 1032 },
			["Pablosanchez|raden"] = { 4, 10, -101, 1133 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 1086 },
			["Çlix|pagle"] = { 6, 6, 38, 1085 },
			["Mondozen|raden"] = { 4, 8, -24, 1137 },
			["Omnixide|raden"] = { 4, 8, -9, 1117 },
			["Anytips|pagle"] = { 5, 6, -12, 1015 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 1018 },
			["Reckington|raden"] = { 11, 0, 44, 882 },
			["Tortaslayer|raden"] = { 11, 0, 54, 881 },
			["Bamboi|pagle"] = { 6, 4, 11, 1179 },
			["Sponsor|raden"] = { 8, 2, 25, 1151 },
			["Verbzy|raden"] = { 6, 4, 92, 1180 },
			["Youcutebb|raden"] = { 8, 2, 30, 1151 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 577 },
			["Slumpbucks|raden"] = { 5, 4, 12, 1061 },
			["Spongeboby|pagle"] = { 3, 6, -24, 1148 },
			["Champmage|raden"] = { 4, 4, -28, 1287 },
			["Saintarmor|pagle"] = { 4, 4, 24, 937 },
			["Drgspit|pagle"] = { 3, 4, 17, 1220 },
			["Saintjuan|raden"] = { 2, 5, -15, 1117 },
			["Theweave|raden"] = { 3, 4, -36, 1075 },
			["Windstorm|raden"] = { 2, 5, -44, 1200 },
			["Chotter|pagle"] = { 3, 3, 41, 978 },
			["Deathundeath|pagle"] = { 2, 4, 18, 994 },
			["Defeated|raden"] = { 3, 3, -11, 1117 },
			["Menotsmart|raden"] = { 3, 3, 51, 1132 },
			["Skeletonzx|galakras"] = { 6, 0, 15, 757 },
			["Guanyîn|raden"] = { 1, 4, -26, 901 },
			["Huntardspec|raden"] = { 2, 3, 14, 1068 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1254 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 1202 },
			["Radendznuts|raden"] = { 1, 4, -23, 899 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 1140 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 1080 },
			["Roach|raden"] = { 0, 4, -38, 1120 },
			["Ganggangg|immerseus"] = { 2, 1, 27, 110 },
			["Leddyx|pagle"] = { 2, 1, 25, 115 },
			["Plum|raden"] = { 2, 1, 10, 1144 },
			["Rockmejalala|nazgrim"] = { 0, 3, -6, 937 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 1067 },
			["Carnilumen|pagle"] = { 2, 0, 18, 1117 },
			["Cornflakes|raden"] = { 0, 2, 0, 1202 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1377 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1297 },
			["Magdalenia|pagle"] = { 0, 2, -23, 1202 },
			["Møønzx|galakras"] = { 2, 0, 4, 757 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 757 },
			["Slumplord|raden"] = { 0, 2, -12, 969 },
			["Stattic|arugal-au"] = { 2, 0, 19, 1062 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1297 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 937 },
			["Champlock|raden"] = { 0, 1, -10, 1076 },
			["Chumpele|raden"] = { 0, 1, -11, 1135 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1297 },
			["Hifukface|raden"] = { 1, 0, 5, 1411 },
		},
	},
}

