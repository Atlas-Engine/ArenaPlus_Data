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
	built = 1797368394,
	builtText = "2026-12-15 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 9, 0, 397 },
			["Skeletonzx|galakras"] = { 5, 0, 10, 577 },
			["Radendznuts|raden"] = { 1, 3, -10, 720 },
			["Jimcramer|raden"] = { 1, 2, -17, 676 },
			["Juliuscaesar|pagle"] = { 2, 1, 40, 577 },
			["Møønzx|galakras"] = { 2, 0, 4, 577 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 577 },
			["Reckington|raden"] = { 1, 0, 3, 702 },
			["Tortaslayer|raden"] = { 1, 0, 4, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 763 },
			["Stealurgirl|raden"] = { 27, 18, 24, 762 },
			["Jimcramer|raden"] = { 16, 17, -17, 676 },
			["Nurfmedk|raden"] = { 19, 14, 16, 737 },
			["Reckology|raden"] = { 19, 14, 52, 736 },
			["Bigf|arugal-au"] = { 13, 11, 165, 724 },
			["Spongethroby|pagle"] = { 9, 13, -30, 851 },
			["Drogon|immerseus"] = { 12, 9, 55, 895 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 577 },
			["Statticw|arugal-au"] = { 12, 9, 14, 732 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 893 },
			["Lukew|pagle"] = { 7, 13, -53, 859 },
			["Slumpfoo|raden"] = { 7, 13, -32, 860 },
			["Røach|raden"] = { 9, 9, 20, 852 },
			["Pablosanchez|raden"] = { 4, 10, -101, 953 },
			["Saintarmor|pagle"] = { 7, 6, 16, 757 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 906 },
			["Çlix|pagle"] = { 6, 6, 38, 905 },
			["Mondozen|raden"] = { 4, 8, -24, 957 },
			["Omnixide|raden"] = { 4, 8, -9, 937 },
			["Anytips|pagle"] = { 5, 6, -12, 836 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 838 },
			["Reckington|raden"] = { 11, 0, 44, 702 },
			["Tortaslayer|raden"] = { 11, 0, 54, 701 },
			["Bamboi|pagle"] = { 6, 4, 11, 999 },
			["Sponsor|raden"] = { 8, 2, 25, 971 },
			["Verbzy|raden"] = { 6, 4, 92, 1000 },
			["Youcutebb|raden"] = { 8, 2, 30, 971 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 397 },
			["Slumpbucks|raden"] = { 5, 4, 12, 881 },
			["Spongeboby|pagle"] = { 3, 6, -24, 968 },
			["Champmage|raden"] = { 4, 4, -28, 1107 },
			["Nazmirr|pagle"] = { 4, 4, -8, 1332 },
			["Rockmejalala|nazgrim"] = { 3, 5, 4, 757 },
			["Drgspit|pagle"] = { 3, 4, 17, 1040 },
			["Saintjuan|raden"] = { 2, 5, -15, 937 },
			["Theweave|raden"] = { 3, 4, -36, 895 },
			["Windstorm|raden"] = { 2, 5, -44, 1020 },
			["Chotter|pagle"] = { 3, 3, 41, 798 },
			["Deathundeath|pagle"] = { 2, 4, 18, 814 },
			["Defeated|raden"] = { 3, 3, -11, 937 },
			["Menotsmart|raden"] = { 3, 3, 51, 952 },
			["Skeletonzx|galakras"] = { 6, 0, 15, 577 },
			["Guanyîn|raden"] = { 1, 4, -26, 722 },
			["Huntardspec|raden"] = { 2, 3, 14, 888 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1074 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 1022 },
			["Radendznuts|raden"] = { 1, 4, -23, 720 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 960 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 900 },
			["Roach|raden"] = { 0, 4, -38, 940 },
			["Carnilumen|pagle"] = { 3, 0, 32, 937 },
			["Plum|raden"] = { 2, 1, 10, 964 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 887 },
			["Cornflakes|raden"] = { 0, 2, 0, 1022 },
			["Ganggangg|immerseus"] = { 2, 0, 28, 937 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1197 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1117 },
			["Leddyx|pagle"] = { 2, 0, 26, 937 },
			["Magdalenia|pagle"] = { 0, 2, -23, 1022 },
			["Møønzx|galakras"] = { 2, 0, 4, 577 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 577 },
			["Slumplord|raden"] = { 0, 2, -12, 789 },
			["Stattic|arugal-au"] = { 2, 0, 19, 882 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1117 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 757 },
			["Champlock|raden"] = { 0, 1, -10, 896 },
			["Chumpele|raden"] = { 0, 1, -11, 956 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1117 },
			["Hifukface|raden"] = { 1, 0, 5, 1232 },
		},
	},
}

