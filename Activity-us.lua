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
	built = 1798174789,
	builtText = "2026-12-24 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 8, 7, -27, 8 },
			["Ihuntyourmum|arugal-au"] = { 8, 7, 12, 17 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 14, 7, -2, 8 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 17 },
			["Ggodg|pagle"] = { 1, 6, -4, 68 },
			["Jujubeanz|raden"] = { 1, 4, -27, 65 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 24 },
			["Dankorbs|pagle"] = { 1, 3, -9, 66 },
			["Euspy|raden"] = { 4, 0, 56, 143 },
			["Miposhká|lei-shen"] = { 1, 2, 15, 117 },
			["Piratepete|raden"] = { 2, 1, 21, 96 },
			["Savvy|immerseus"] = { 1, 2, 7, 96 },
			["Champlock|raden"] = { 0, 2, -8, 159 },
			["Dankenelf|pagle"] = { 0, 2, -21, 92 },
			["Someidiot|raden"] = { 0, 2, -10, 158 },
			["Mikaylaa|raden"] = { 0, 1, -14, 102 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 14, 7, -2, 8 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 17 },
			["Ggodg|pagle"] = { 1, 6, -4, 68 },
			["Miposhká|lei-shen"] = { 2, 4, 39, 117 },
			["Savvy|immerseus"] = { 2, 4, 30, 96 },
			["Stattic|arugal-au"] = { 6, 0, 20, 276 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 276 },
			["Jujubeanz|raden"] = { 1, 4, -27, 65 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 24 },
			["Dankorbs|pagle"] = { 1, 3, -9, 66 },
			["Euspy|raden"] = { 4, 0, 56, 143 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 227 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 277 },
			["Piratepete|raden"] = { 2, 1, 21, 96 },
			["Totemzz|immerseus"] = { 0, 3, 0, 316 },
			["Westjet|raden"] = { 1, 2, 5, 276 },
			["Champlock|raden"] = { 0, 2, -8, 159 },
			["Dankenelf|pagle"] = { 0, 2, -21, 92 },
			["Someidiot|raden"] = { 0, 2, -10, 158 },
			["Blankisa|raden"] = { 0, 1, -4, 296 },
			["Chotter|pagle"] = { 0, 1, -1, 332 },
			["Isabellee|raden"] = { 0, 1, -3, 276 },
			["Mikaylaa|raden"] = { 0, 1, -14, 102 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 16, 7, 9, 8 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 17 },
			["Ggodg|pagle"] = { 1, 6, -4, 68 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 117 },
			["Savvy|immerseus"] = { 2, 4, 30, 96 },
			["Stattic|arugal-au"] = { 6, 0, 20, 276 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 276 },
			["Jujubeanz|raden"] = { 1, 4, -27, 65 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 24 },
			["Dankorbs|pagle"] = { 1, 3, -9, 66 },
			["Euspy|raden"] = { 4, 0, 56, 143 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 227 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 609 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 277 },
			["Piratepete|raden"] = { 2, 1, 21, 96 },
			["Totemzz|immerseus"] = { 0, 3, 0, 316 },
			["Westjet|raden"] = { 1, 2, 5, 276 },
			["Champlock|raden"] = { 0, 2, -8, 159 },
			["Dankenelf|pagle"] = { 0, 2, -21, 92 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 380 },
			["Someidiot|raden"] = { 0, 2, -10, 158 },
			["Blankisa|raden"] = { 0, 1, -4, 296 },
			["Chotter|pagle"] = { 0, 1, -1, 332 },
			["Isabellee|raden"] = { 0, 1, -3, 276 },
			["Knucklès|pagle"] = { 0, 1, -15, 456 },
			["Mikaylaa|raden"] = { 0, 1, -14, 102 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 20, 9, 54, 1241 },
			["Virtuoso|raden"] = { 20, 9, 54, 1242 },
			["Cconsequence|raden"] = { 16, 7, 9, 8 },
			["Atreyuz|galakras"] = { 12, 9, 14, 1356 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 1356 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 17 },
			["Miposhká|lei-shen"] = { 5, 10, 91, 117 },
			["Stattic|arugal-au"] = { 7, 7, -61, 276 },
			["Ynweaver|nazgrim"] = { 7, 7, -48, 276 },
			["Naïlo|galakras"] = { 7, 5, 154, 1312 },
			["Dásh|nazgrim"] = { 3, 7, -23, 1356 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 1356 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 1325 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 1356 },
			["Nuzzles|raden"] = { 2, 7, -54, 1308 },
			["Piratepete|raden"] = { 7, 2, 116, 96 },
			["Sadarade|raden"] = { 2, 7, -60, 1307 },
			["Twangly|pagle"] = { 3, 5, -27, 1439 },
			["Butthuff|pagle"] = { 1, 6, -27, 1399 },
			["Ggodg|pagle"] = { 1, 6, -4, 68 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 1356 },
			["Savvy|immerseus"] = { 2, 4, 30, 96 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 1384 },
			["Forbes|pagle"] = { 1, 4, -39, 1381 },
			["Jujubeanz|raden"] = { 1, 4, -27, 65 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 24 },
			["Dankorbs|pagle"] = { 1, 3, -9, 66 },
			["Euspy|raden"] = { 4, 0, 56, 143 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 227 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 609 },
			["Bouddha|raden"] = { 3, 0, 18, 996 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 277 },
			["Totemzz|immerseus"] = { 0, 3, 0, 316 },
			["Westjet|raden"] = { 1, 2, 5, 276 },
			["Brètt|raden"] = { 1, 1, 23, 1176 },
			["Champlock|raden"] = { 0, 2, -8, 159 },
			["Dankenelf|pagle"] = { 0, 2, -21, 92 },
			["Gooseus|pagle"] = { 2, 0, 25, 1069 },
			["Hustlehard|pagle"] = { 0, 2, 0, 1295 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 1176 },
			["Lokopoko|pagle"] = { 0, 2, 0, 1365 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 380 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 1176 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 996 },
			["Someidiot|raden"] = { 0, 2, -10, 158 },
			["Statticw|arugal-au"] = { 2, 0, 28, 1312 },
			["Blankisa|raden"] = { 0, 1, -4, 296 },
			["Champmage|raden"] = { 1, 0, 10, 1370 },
			["Chotter|pagle"] = { 0, 1, -1, 332 },
			["Hewters|lei-shen"] = { 0, 1, -6, 996 },
			["Isabellee|raden"] = { 0, 1, -3, 276 },
			["Knucklès|pagle"] = { 0, 1, -15, 456 },
			["Larvá|raden"] = { 0, 1, -13, 1356 },
			["Mikaylaa|raden"] = { 0, 1, -14, 102 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 1176 },
		},
	},
}

