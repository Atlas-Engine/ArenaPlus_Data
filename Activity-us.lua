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
	built = 1798163989,
	builtText = "2026-12-24 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Miposhká|lei-shen"] = { 1, 2, 24, 28 },
			["Savvy|immerseus"] = { 1, 2, 23, 37 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 96 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 96 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 47 },
			["Miposhká|lei-shen"] = { 1, 2, 24, 28 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 97 },
			["Savvy|immerseus"] = { 1, 2, 23, 37 },
			["Totemzz|immerseus"] = { 0, 3, 0, 136 },
			["Westjet|raden"] = { 1, 2, 5, 96 },
			["Blankisa|raden"] = { 0, 1, -4, 116 },
			["Chotter|pagle"] = { 0, 1, -1, 152 },
			["Isabellee|raden"] = { 0, 1, -3, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 96 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 96 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 47 },
			["Miposhká|lei-shen"] = { 1, 3, 24, 28 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 97 },
			["Savvy|immerseus"] = { 1, 2, 23, 37 },
			["Totemzz|immerseus"] = { 0, 3, 0, 136 },
			["Westjet|raden"] = { 1, 2, 5, 96 },
			["Cconsequence|raden"] = { 2, 0, 11, 200 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 200 },
			["Blankisa|raden"] = { 0, 1, -4, 116 },
			["Chotter|pagle"] = { 0, 1, -1, 152 },
			["Isabellee|raden"] = { 0, 1, -3, 96 },
			["Knucklès|pagle"] = { 0, 1, -15, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 96 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 96 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 47 },
			["Miposhká|lei-shen"] = { 1, 3, 24, 28 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 429 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 97 },
			["Savvy|immerseus"] = { 1, 2, 23, 37 },
			["Totemzz|immerseus"] = { 0, 3, 0, 136 },
			["Westjet|raden"] = { 1, 2, 5, 96 },
			["Cconsequence|raden"] = { 2, 0, 11, 200 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 200 },
			["Blankisa|raden"] = { 0, 1, -4, 116 },
			["Chotter|pagle"] = { 0, 1, -1, 152 },
			["Isabellee|raden"] = { 0, 1, -3, 96 },
			["Knucklès|pagle"] = { 0, 1, -15, 276 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 1061 },
			["Virtuoso|raden"] = { 37, 10, 104, 1062 },
			["Atreyuz|galakras"] = { 12, 9, 14, 1176 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 1176 },
			["Miposhká|lei-shen"] = { 8, 11, 126, 28 },
			["Naïlo|galakras"] = { 7, 7, 154, 1132 },
			["Stattic|arugal-au"] = { 7, 7, -61, 96 },
			["Ynweaver|nazgrim"] = { 7, 7, -48, 96 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 1268 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 1267 },
			["Dásh|nazgrim"] = { 3, 7, -23, 1176 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 1176 },
			["Totemzz|immerseus"] = { 4, 6, 61, 136 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 1145 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1329 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1356 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1317 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 1176 },
			["Nuzzles|raden"] = { 2, 7, -54, 1128 },
			["Sadarade|raden"] = { 2, 7, -60, 1127 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1338 },
			["Twangly|pagle"] = { 3, 5, -27, 1259 },
			["Butthuff|pagle"] = { 1, 6, -27, 1219 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 1176 },
			["Piratepete|raden"] = { 5, 1, 95, 996 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 1204 },
			["Forbes|pagle"] = { 1, 4, -39, 1201 },
			["Nøved|pagle"] = { 3, 2, 37, 1356 },
			["Theweave|raden"] = { 4, 1, 12, 1264 },
			["Xander|raden"] = { 4, 1, 15, 1262 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 47 },
			["Moneymay|pagle"] = { 2, 2, -6, 1387 },
			["Xcen|raden"] = { 1, 3, 22, 1383 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 429 },
			["Bbatta|pagle"] = { 0, 3, 0, 1436 },
			["Bouddha|raden"] = { 3, 0, 18, 816 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 97 },
			["Savvy|immerseus"] = { 1, 2, 23, 37 },
			["Westjet|raden"] = { 1, 2, 5, 96 },
			["Brètt|raden"] = { 1, 1, 23, 996 },
			["Cconsequence|raden"] = { 2, 0, 11, 200 },
			["Creamytotem|galakras"] = { 0, 2, 0, 1274 },
			["Gooseus|pagle"] = { 2, 0, 25, 889 },
			["Hustlehard|pagle"] = { 0, 2, 0, 1115 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 996 },
			["Lokopoko|pagle"] = { 0, 2, 0, 1185 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 200 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 996 },
			["Reflex|raden"] = { 1, 1, 5, 1342 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 816 },
			["Statticw|arugal-au"] = { 2, 0, 28, 1132 },
			["Blankisa|raden"] = { 0, 1, -4, 116 },
			["Champmage|raden"] = { 1, 0, 10, 1190 },
			["Chotter|pagle"] = { 0, 1, -1, 152 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1431 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1416 },
			["Hewters|lei-shen"] = { 0, 1, -6, 816 },
			["Isabellee|raden"] = { 0, 1, -3, 96 },
			["Knucklès|pagle"] = { 0, 1, -15, 276 },
			["Larvá|raden"] = { 0, 1, -13, 1176 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 996 },
			["Strikebike|pagle"] = { 0, 1, 0, 1375 },
		},
	},
}

