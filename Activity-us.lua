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
	built = 1797371989,
	builtText = "2026-12-15 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 9, 0, 457 },
			["Skeletonzx|galakras"] = { 5, 0, 10, 637 },
			["Juliuscaesar|pagle"] = { 2, 1, 40, 637 },
			["Møønzx|galakras"] = { 2, 0, 4, 637 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 637 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 823 },
			["Stealurgirl|raden"] = { 27, 18, 24, 822 },
			["Jimcramer|raden"] = { 16, 17, -17, 736 },
			["Nurfmedk|raden"] = { 19, 14, 16, 796 },
			["Reckology|raden"] = { 19, 14, 52, 796 },
			["Bigf|arugal-au"] = { 13, 11, 165, 784 },
			["Spongethroby|pagle"] = { 9, 13, -30, 911 },
			["Drogon|immerseus"] = { 12, 9, 55, 955 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 637 },
			["Statticw|arugal-au"] = { 12, 9, 14, 792 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 953 },
			["Lukew|pagle"] = { 7, 13, -53, 919 },
			["Slumpfoo|raden"] = { 7, 13, -32, 920 },
			["Røach|raden"] = { 9, 9, 20, 912 },
			["Pablosanchez|raden"] = { 4, 10, -101, 1013 },
			["Saintarmor|pagle"] = { 7, 6, 16, 817 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 966 },
			["Çlix|pagle"] = { 6, 6, 38, 965 },
			["Mondozen|raden"] = { 4, 8, -24, 1017 },
			["Omnixide|raden"] = { 4, 8, -9, 997 },
			["Anytips|pagle"] = { 5, 6, -12, 895 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 898 },
			["Reckington|raden"] = { 11, 0, 44, 762 },
			["Tortaslayer|raden"] = { 11, 0, 54, 761 },
			["Bamboi|pagle"] = { 6, 4, 11, 1059 },
			["Sponsor|raden"] = { 8, 2, 25, 1031 },
			["Verbzy|raden"] = { 6, 4, 92, 1060 },
			["Youcutebb|raden"] = { 8, 2, 30, 1031 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 457 },
			["Slumpbucks|raden"] = { 5, 4, 12, 941 },
			["Spongeboby|pagle"] = { 3, 6, -24, 1028 },
			["Champmage|raden"] = { 4, 4, -28, 1167 },
			["Nazmirr|pagle"] = { 4, 4, -8, 1392 },
			["Rockmejalala|nazgrim"] = { 3, 5, 4, 817 },
			["Drgspit|pagle"] = { 3, 4, 17, 1100 },
			["Saintjuan|raden"] = { 2, 5, -15, 997 },
			["Theweave|raden"] = { 3, 4, -36, 955 },
			["Windstorm|raden"] = { 2, 5, -44, 1080 },
			["Chotter|pagle"] = { 3, 3, 41, 858 },
			["Deathundeath|pagle"] = { 2, 4, 18, 874 },
			["Defeated|raden"] = { 3, 3, -11, 997 },
			["Menotsmart|raden"] = { 3, 3, 51, 1012 },
			["Skeletonzx|galakras"] = { 6, 0, 15, 637 },
			["Guanyîn|raden"] = { 1, 4, -26, 781 },
			["Huntardspec|raden"] = { 2, 3, 14, 948 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1134 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 1082 },
			["Radendznuts|raden"] = { 1, 4, -23, 779 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 1020 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 960 },
			["Roach|raden"] = { 0, 4, -38, 1000 },
			["Carnilumen|pagle"] = { 3, 0, 32, 997 },
			["Plum|raden"] = { 2, 1, 10, 1024 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 947 },
			["Cornflakes|raden"] = { 0, 2, 0, 1082 },
			["Ganggangg|immerseus"] = { 2, 0, 28, 997 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1257 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1177 },
			["Leddyx|pagle"] = { 2, 0, 26, 997 },
			["Magdalenia|pagle"] = { 0, 2, -23, 1082 },
			["Møønzx|galakras"] = { 2, 0, 4, 637 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 637 },
			["Slumplord|raden"] = { 0, 2, -12, 849 },
			["Stattic|arugal-au"] = { 2, 0, 19, 942 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1177 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 817 },
			["Champlock|raden"] = { 0, 1, -10, 956 },
			["Chumpele|raden"] = { 0, 1, -11, 1015 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1177 },
			["Hifukface|raden"] = { 1, 0, 5, 1291 },
		},
	},
}

