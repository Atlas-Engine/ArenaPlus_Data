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
	built = 1798156787,
	builtText = "2026-12-24 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Feeldarkness|pagle"] = { 0, 3, 0, 14 },
			["Totemzz|immerseus"] = { 0, 3, 0, 15 },
			["Chotter|pagle"] = { 0, 1, -1, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Feeldarkness|pagle"] = { 0, 3, 0, 14 },
			["Totemzz|immerseus"] = { 0, 3, 0, 15 },
			["Cconsequence|raden"] = { 2, 0, 11, 80 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 80 },
			["Chotter|pagle"] = { 0, 1, -1, 32 },
			["Knucklès|pagle"] = { 0, 1, -15, 156 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 309 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 14 },
			["Totemzz|immerseus"] = { 0, 3, 0, 15 },
			["Cconsequence|raden"] = { 2, 0, 11, 80 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 80 },
			["Chotter|pagle"] = { 0, 1, -1, 32 },
			["Knucklès|pagle"] = { 0, 1, -15, 156 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 156 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 309 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 14 },
			["Totemzz|immerseus"] = { 0, 3, 0, 15 },
			["Bouddha|raden"] = { 2, 0, 14, 696 },
			["Cconsequence|raden"] = { 2, 0, 11, 80 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 80 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 696 },
			["Chotter|pagle"] = { 0, 1, -1, 32 },
			["Hewters|lei-shen"] = { 0, 1, -6, 696 },
			["Knucklès|pagle"] = { 0, 1, -15, 156 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 156 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 941 },
			["Virtuoso|raden"] = { 37, 10, 104, 942 },
			["Atreyuz|galakras"] = { 12, 9, 14, 1056 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 1056 },
			["Miposhká|lei-shen"] = { 7, 9, 102, 156 },
			["Naïlo|galakras"] = { 7, 7, 154, 1012 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 1148 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 1147 },
			["Dásh|nazgrim"] = { 3, 7, -23, 1056 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 1056 },
			["Totemzz|immerseus"] = { 4, 6, 61, 15 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 1025 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1209 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1236 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1197 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 1056 },
			["Nuzzles|raden"] = { 2, 7, -54, 1008 },
			["Sadarade|raden"] = { 2, 7, -60, 1007 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1218 },
			["Stattic|arugal-au"] = { 1, 7, -81, 909 },
			["Twangly|pagle"] = { 3, 5, -27, 1139 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 876 },
			["Butthuff|pagle"] = { 1, 6, -27, 1099 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 1056 },
			["Piratepete|raden"] = { 5, 1, 95, 876 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 1084 },
			["Forbes|pagle"] = { 1, 4, -39, 1081 },
			["Nøved|pagle"] = { 3, 2, 37, 1236 },
			["Theweave|raden"] = { 4, 1, 12, 1144 },
			["Xander|raden"] = { 4, 1, 15, 1142 },
			["Moneymay|pagle"] = { 2, 2, -6, 1267 },
			["Xcen|raden"] = { 1, 3, 22, 1263 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 309 },
			["Bbatta|pagle"] = { 0, 3, 0, 1316 },
			["Bouddha|raden"] = { 3, 0, 18, 696 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1382 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 14 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1382 },
			["Brètt|raden"] = { 1, 1, 23, 876 },
			["Cconsequence|raden"] = { 2, 0, 11, 80 },
			["Creamytotem|galakras"] = { 0, 2, 0, 1154 },
			["Gooseus|pagle"] = { 2, 0, 25, 769 },
			["Hustlehard|pagle"] = { 0, 2, 0, 995 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 876 },
			["Lokopoko|pagle"] = { 0, 2, 0, 1065 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 80 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 876 },
			["Reflex|raden"] = { 1, 1, 5, 1222 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 696 },
			["Statticw|arugal-au"] = { 2, 0, 28, 1011 },
			["Champmage|raden"] = { 1, 0, 10, 1070 },
			["Chotter|pagle"] = { 0, 1, -1, 32 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1311 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1296 },
			["Drogon|immerseus"] = { 0, 1, -4, 1368 },
			["Hewters|lei-shen"] = { 0, 1, -6, 696 },
			["Knucklès|pagle"] = { 0, 1, -15, 156 },
			["Larvá|raden"] = { 0, 1, -13, 1056 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 876 },
			["Strikebike|pagle"] = { 0, 1, 0, 1255 },
		},
	},
}

