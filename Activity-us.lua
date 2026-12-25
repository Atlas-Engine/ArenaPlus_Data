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
	built = 1798160387,
	builtText = "2026-12-24 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 36 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 36 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 37 },
			["Westjet|raden"] = { 1, 2, 5, 36 },
			["Blankisa|raden"] = { 0, 1, -4, 56 },
			["Isabellee|raden"] = { 0, 1, -3, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 36 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 36 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 74 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 37 },
			["Totemzz|immerseus"] = { 0, 3, 0, 75 },
			["Westjet|raden"] = { 1, 2, 5, 36 },
			["Blankisa|raden"] = { 0, 1, -4, 56 },
			["Cconsequence|raden"] = { 1, 0, 3, 140 },
			["Chotter|pagle"] = { 0, 1, -1, 92 },
			["Isabellee|raden"] = { 0, 1, -3, 36 },
			["Mythologic|nazgrim"] = { 1, 0, 7, 140 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 36 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 36 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 74 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 37 },
			["Totemzz|immerseus"] = { 0, 3, 0, 75 },
			["Westjet|raden"] = { 1, 2, 5, 36 },
			["Cconsequence|raden"] = { 2, 0, 11, 140 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 140 },
			["Blankisa|raden"] = { 0, 1, -4, 56 },
			["Chotter|pagle"] = { 0, 1, -1, 92 },
			["Isabellee|raden"] = { 0, 1, -3, 36 },
			["Knucklès|pagle"] = { 0, 1, -15, 216 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 36 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 36 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 369 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 74 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 37 },
			["Totemzz|immerseus"] = { 0, 3, 0, 75 },
			["Westjet|raden"] = { 1, 2, 5, 36 },
			["Cconsequence|raden"] = { 2, 0, 11, 140 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 140 },
			["Blankisa|raden"] = { 0, 1, -4, 56 },
			["Chotter|pagle"] = { 0, 1, -1, 92 },
			["Isabellee|raden"] = { 0, 1, -3, 36 },
			["Knucklès|pagle"] = { 0, 1, -15, 216 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 216 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 1001 },
			["Virtuoso|raden"] = { 37, 10, 104, 1002 },
			["Atreyuz|galakras"] = { 12, 9, 14, 1116 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 1116 },
			["Miposhká|lei-shen"] = { 7, 9, 102, 216 },
			["Naïlo|galakras"] = { 7, 7, 154, 1072 },
			["Stattic|arugal-au"] = { 7, 7, -61, 36 },
			["Ynweaver|nazgrim"] = { 7, 7, -48, 36 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 1208 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 1207 },
			["Dásh|nazgrim"] = { 3, 7, -23, 1116 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 1116 },
			["Totemzz|immerseus"] = { 4, 6, 61, 75 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 1085 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1269 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1296 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1257 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 1116 },
			["Nuzzles|raden"] = { 2, 7, -54, 1068 },
			["Sadarade|raden"] = { 2, 7, -60, 1067 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1278 },
			["Twangly|pagle"] = { 3, 5, -27, 1199 },
			["Butthuff|pagle"] = { 1, 6, -27, 1159 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 1116 },
			["Piratepete|raden"] = { 5, 1, 95, 936 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 1144 },
			["Forbes|pagle"] = { 1, 4, -39, 1141 },
			["Nøved|pagle"] = { 3, 2, 37, 1296 },
			["Theweave|raden"] = { 4, 1, 12, 1204 },
			["Xander|raden"] = { 4, 1, 15, 1202 },
			["Moneymay|pagle"] = { 2, 2, -6, 1327 },
			["Xcen|raden"] = { 1, 3, 22, 1323 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 369 },
			["Bbatta|pagle"] = { 0, 3, 0, 1376 },
			["Bouddha|raden"] = { 3, 0, 18, 756 },
			["Feeldarkness|pagle"] = { 0, 3, 0, 74 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 37 },
			["Westjet|raden"] = { 1, 2, 5, 36 },
			["Brètt|raden"] = { 1, 1, 23, 936 },
			["Cconsequence|raden"] = { 2, 0, 11, 140 },
			["Creamytotem|galakras"] = { 0, 2, 0, 1214 },
			["Gooseus|pagle"] = { 2, 0, 25, 829 },
			["Hustlehard|pagle"] = { 0, 2, 0, 1055 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 936 },
			["Lokopoko|pagle"] = { 0, 2, 0, 1125 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 140 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 936 },
			["Reflex|raden"] = { 1, 1, 5, 1282 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 756 },
			["Statticw|arugal-au"] = { 2, 0, 28, 1071 },
			["Blankisa|raden"] = { 0, 1, -4, 56 },
			["Champmage|raden"] = { 1, 0, 10, 1130 },
			["Chotter|pagle"] = { 0, 1, -1, 92 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1371 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1356 },
			["Drogon|immerseus"] = { 0, 1, -4, 1428 },
			["Hewters|lei-shen"] = { 0, 1, -6, 756 },
			["Isabellee|raden"] = { 0, 1, -3, 36 },
			["Knucklès|pagle"] = { 0, 1, -15, 216 },
			["Larvá|raden"] = { 0, 1, -13, 1116 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 936 },
			["Strikebike|pagle"] = { 0, 1, 0, 1315 },
		},
	},
}

