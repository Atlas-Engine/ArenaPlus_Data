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
	built = 1798153190,
	builtText = "2026-12-24 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 1, 0, 3, 20 },
			["Mythologic|nazgrim"] = { 1, 0, 7, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 2, 0, 11, 20 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 20 },
			["Knucklès|pagle"] = { 0, 1, -15, 96 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 249 },
			["Cconsequence|raden"] = { 2, 0, 11, 20 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 20 },
			["Knucklès|pagle"] = { 0, 1, -15, 96 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 96 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 249 },
			["Bouddha|raden"] = { 2, 0, 14, 636 },
			["Cconsequence|raden"] = { 2, 0, 11, 20 },
			["Gooseus|pagle"] = { 2, 0, 25, 709 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 20 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 636 },
			["Hewters|lei-shen"] = { 0, 1, -6, 636 },
			["Knucklès|pagle"] = { 0, 1, -15, 96 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 96 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 881 },
			["Virtuoso|raden"] = { 37, 10, 104, 882 },
			["Atreyuz|galakras"] = { 12, 9, 14, 996 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 996 },
			["Miposhká|lei-shen"] = { 7, 9, 102, 96 },
			["Naïlo|galakras"] = { 7, 7, 154, 952 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 1088 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 1087 },
			["Dásh|nazgrim"] = { 3, 7, -23, 996 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 996 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 965 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1149 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1176 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1137 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 996 },
			["Nuzzles|raden"] = { 2, 7, -54, 948 },
			["Sadarade|raden"] = { 2, 7, -60, 947 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1158 },
			["Stattic|arugal-au"] = { 1, 7, -81, 849 },
			["Twangly|pagle"] = { 3, 5, -27, 1079 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 816 },
			["Butthuff|pagle"] = { 1, 6, -27, 1039 },
			["Totemzz|immerseus"] = { 4, 3, 61, 1259 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 996 },
			["Piratepete|raden"] = { 5, 1, 95, 816 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 1024 },
			["Forbes|pagle"] = { 1, 4, -39, 1021 },
			["Nøved|pagle"] = { 3, 2, 37, 1176 },
			["Theweave|raden"] = { 4, 1, 12, 1084 },
			["Xander|raden"] = { 4, 1, 15, 1082 },
			["Moneymay|pagle"] = { 2, 2, -6, 1207 },
			["Xcen|raden"] = { 1, 3, 22, 1204 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 249 },
			["Bbatta|pagle"] = { 0, 3, 0, 1256 },
			["Bouddha|raden"] = { 3, 0, 18, 636 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1322 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1322 },
			["Brètt|raden"] = { 1, 1, 23, 816 },
			["Cconsequence|raden"] = { 2, 0, 11, 20 },
			["Creamytotem|galakras"] = { 0, 2, 0, 1094 },
			["Gooseus|pagle"] = { 2, 0, 25, 709 },
			["Hustlehard|pagle"] = { 0, 2, 0, 935 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 816 },
			["Lokopoko|pagle"] = { 0, 2, 0, 1005 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 20 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 816 },
			["Reflex|raden"] = { 1, 1, 5, 1162 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 636 },
			["Statticw|arugal-au"] = { 2, 0, 28, 952 },
			["Champmage|raden"] = { 1, 0, 10, 1010 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1251 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1236 },
			["Drogon|immerseus"] = { 0, 1, -4, 1308 },
			["Hewters|lei-shen"] = { 0, 1, -6, 636 },
			["Knucklès|pagle"] = { 0, 1, -15, 96 },
			["Larvá|raden"] = { 0, 1, -13, 996 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 816 },
			["Strikebike|pagle"] = { 0, 1, 0, 1195 },
		},
	},
}

