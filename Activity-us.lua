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
	built = 1798167587,
	builtText = "2026-12-24 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Euspy|raden"] = { 4, 0, 56, 23 },
			["Champlock|raden"] = { 0, 2, -8, 39 },
			["Someidiot|raden"] = { 0, 2, -10, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 156 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 156 },
			["Euspy|raden"] = { 4, 0, 56, 23 },
			["Miposhká|lei-shen"] = { 1, 2, 24, 88 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 157 },
			["Savvy|immerseus"] = { 1, 2, 23, 97 },
			["Westjet|raden"] = { 1, 2, 5, 156 },
			["Champlock|raden"] = { 0, 2, -8, 39 },
			["Someidiot|raden"] = { 0, 2, -10, 38 },
			["Blankisa|raden"] = { 0, 1, -4, 176 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 107 },
			["Isabellee|raden"] = { 0, 1, -3, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 156 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 156 },
			["Euspy|raden"] = { 4, 0, 56, 23 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 107 },
			["Miposhká|lei-shen"] = { 1, 3, 24, 88 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 157 },
			["Savvy|immerseus"] = { 1, 2, 23, 97 },
			["Totemzz|immerseus"] = { 0, 3, 0, 195 },
			["Westjet|raden"] = { 1, 2, 5, 156 },
			["Cconsequence|raden"] = { 2, 0, 11, 260 },
			["Champlock|raden"] = { 0, 2, -8, 39 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 260 },
			["Someidiot|raden"] = { 0, 2, -10, 38 },
			["Blankisa|raden"] = { 0, 1, -4, 176 },
			["Chotter|pagle"] = { 0, 1, -1, 212 },
			["Isabellee|raden"] = { 0, 1, -3, 156 },
			["Knucklès|pagle"] = { 0, 1, -15, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stattic|arugal-au"] = { 6, 0, 20, 156 },
			["Ynweaver|nazgrim"] = { 6, 0, 22, 156 },
			["Euspy|raden"] = { 4, 0, 56, 23 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 107 },
			["Miposhká|lei-shen"] = { 1, 3, 24, 88 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 489 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 157 },
			["Savvy|immerseus"] = { 1, 2, 23, 97 },
			["Totemzz|immerseus"] = { 0, 3, 0, 195 },
			["Westjet|raden"] = { 1, 2, 5, 156 },
			["Cconsequence|raden"] = { 2, 0, 11, 260 },
			["Champlock|raden"] = { 0, 2, -8, 39 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 260 },
			["Someidiot|raden"] = { 0, 2, -10, 38 },
			["Blankisa|raden"] = { 0, 1, -4, 176 },
			["Chotter|pagle"] = { 0, 1, -1, 212 },
			["Isabellee|raden"] = { 0, 1, -3, 156 },
			["Knucklès|pagle"] = { 0, 1, -15, 336 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 1121 },
			["Virtuoso|raden"] = { 37, 10, 104, 1122 },
			["Atreyuz|galakras"] = { 12, 9, 14, 1236 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 1236 },
			["Stattic|arugal-au"] = { 7, 7, -61, 156 },
			["Ynweaver|nazgrim"] = { 7, 7, -48, 156 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 1328 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 1327 },
			["Miposhká|lei-shen"] = { 4, 8, 76, 88 },
			["Naïlo|galakras"] = { 7, 5, 154, 1192 },
			["Dásh|nazgrim"] = { 3, 7, -23, 1236 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 1236 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 1205 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1389 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1416 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1377 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 1236 },
			["Nuzzles|raden"] = { 2, 7, -54, 1188 },
			["Sadarade|raden"] = { 2, 7, -60, 1187 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1398 },
			["Twangly|pagle"] = { 3, 5, -27, 1319 },
			["Butthuff|pagle"] = { 1, 6, -27, 1279 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 1236 },
			["Piratepete|raden"] = { 5, 1, 95, 1056 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 1264 },
			["Forbes|pagle"] = { 1, 4, -39, 1261 },
			["Nøved|pagle"] = { 3, 2, 37, 1416 },
			["Theweave|raden"] = { 4, 1, 12, 1324 },
			["Xander|raden"] = { 4, 1, 15, 1322 },
			["Euspy|raden"] = { 4, 0, 56, 23 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 107 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 489 },
			["Bouddha|raden"] = { 3, 0, 18, 876 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 157 },
			["Savvy|immerseus"] = { 1, 2, 23, 97 },
			["Totemzz|immerseus"] = { 0, 3, 0, 195 },
			["Westjet|raden"] = { 1, 2, 5, 156 },
			["Brètt|raden"] = { 1, 1, 23, 1056 },
			["Cconsequence|raden"] = { 2, 0, 11, 260 },
			["Champlock|raden"] = { 0, 2, -8, 39 },
			["Creamytotem|galakras"] = { 0, 2, 0, 1334 },
			["Gooseus|pagle"] = { 2, 0, 25, 949 },
			["Hustlehard|pagle"] = { 0, 2, 0, 1175 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 1056 },
			["Lokopoko|pagle"] = { 0, 2, 0, 1245 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 260 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 1056 },
			["Reflex|raden"] = { 1, 1, 5, 1402 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 876 },
			["Someidiot|raden"] = { 0, 2, -10, 38 },
			["Statticw|arugal-au"] = { 2, 0, 28, 1191 },
			["Blankisa|raden"] = { 0, 1, -4, 176 },
			["Champmage|raden"] = { 1, 0, 10, 1250 },
			["Chotter|pagle"] = { 0, 1, -1, 212 },
			["Hewters|lei-shen"] = { 0, 1, -6, 876 },
			["Isabellee|raden"] = { 0, 1, -3, 156 },
			["Knucklès|pagle"] = { 0, 1, -15, 336 },
			["Larvá|raden"] = { 0, 1, -13, 1236 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 1056 },
			["Strikebike|pagle"] = { 0, 1, 0, 1435 },
		},
	},
}

