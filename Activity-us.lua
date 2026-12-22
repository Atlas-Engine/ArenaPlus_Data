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
	built = 1797904788,
	builtText = "2026-12-21 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 5, 3, 10, 47 },
			["Nurfmedk|raden"] = { 4, 1, 7, 38 },
			["Reckology|raden"] = { 4, 1, 9, 4 },
			["Brètt|raden"] = { 0, 3, 0, 57 },
			["Boltboy|raden"] = { 1, 0, 4, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 5, 3, 10, 47 },
			["Nurfmedk|raden"] = { 4, 1, 7, 38 },
			["Reckology|raden"] = { 4, 1, 9, 4 },
			["Møonxz|raden"] = { 4, 0, 45, 106 },
			["Brètt|raden"] = { 0, 3, 0, 57 },
			["Blankisa|raden"] = { 0, 2, -8, 86 },
			["Boltboy|raden"] = { 1, 0, 4, 11 },
			["Dominis|lei-shen"] = { 1, 0, 4, 110 },
			["Eixilddam|pagle"] = { 1, 0, 7, 109 },
			["Ginnette|raden"] = { 1, 0, 6, 106 },
			["Ngmi|pagle"] = { 0, 1, -5, 110 },
			["Protmain|raden"] = { 0, 1, -7, 109 },
			["Saintjuan|raden"] = { 1, 0, 7, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 5, 3, 10, 47 },
			["Møonxz|raden"] = { 5, 0, 59, 106 },
			["Nurfmedk|raden"] = { 4, 1, 7, 38 },
			["Reckology|raden"] = { 4, 1, 9, 4 },
			["Cconsequence|raden"] = { 4, 0, 29, 231 },
			["Brètt|raden"] = { 0, 3, 0, 57 },
			["Blankisa|raden"] = { 0, 2, -8, 86 },
			["Boltboy|raden"] = { 1, 0, 4, 11 },
			["Dominis|lei-shen"] = { 1, 0, 4, 110 },
			["Eixilddam|pagle"] = { 1, 0, 7, 109 },
			["Ginnette|raden"] = { 1, 0, 6, 106 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 258 },
			["Ngmi|pagle"] = { 0, 1, -5, 110 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 286 },
			["Protmain|raden"] = { 0, 1, -7, 109 },
			["Saintjuan|raden"] = { 1, 0, 7, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 5, 3, 10, 47 },
			["Møonxz|raden"] = { 5, 0, 59, 106 },
			["Nurfmedk|raden"] = { 4, 1, 7, 38 },
			["Reckology|raden"] = { 4, 1, 9, 4 },
			["Cconsequence|raden"] = { 4, 0, 29, 231 },
			["Brètt|raden"] = { 0, 3, 0, 57 },
			["Blankisa|raden"] = { 0, 2, -8, 86 },
			["Boltboy|raden"] = { 1, 0, 4, 11 },
			["Dominis|lei-shen"] = { 1, 0, 4, 110 },
			["Eixilddam|pagle"] = { 1, 0, 7, 109 },
			["Ginnette|raden"] = { 1, 0, 6, 106 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 258 },
			["Ngmi|pagle"] = { 0, 1, -5, 110 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 286 },
			["Protmain|raden"] = { 0, 1, -7, 109 },
			["Saintjuan|raden"] = { 1, 0, 7, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 1006 },
			["Dat|raden"] = { 15, 15, 69, 1158 },
			["Fabermors|pagle"] = { 12, 17, 60, 1186 },
			["Fingrplay|raden"] = { 12, 17, 11, 1222 },
			["Lavablob|pagle"] = { 13, 15, -24, 1006 },
			["Brètt|raden"] = { 2, 25, -13, 57 },
			["Atreyuz|galakras"] = { 16, 9, 25, 1249 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 1247 },
			["Zuragoo|pagle"] = { 13, 9, 28, 1020 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 1136 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 1006 },
			["Icarryhim|galakras"] = { 13, 4, 48, 1044 },
			["Musician|raden"] = { 16, 1, 83, 1180 },
			["Stealurgirl|raden"] = { 16, 1, 83, 1180 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1381 },
			["Atiko|galakras"] = { 9, 5, 36, 1021 },
			["Killshot|immerseus"] = { 8, 6, 10, 1404 },
			["Jujubeanz|raden"] = { 3, 10, -21, 1202 },
			["Saintjuan|raden"] = { 9, 4, 39, 106 },
			["Mistyxo|raden"] = { 3, 8, -32, 1186 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 1140 },
			["Apechamp|raden"] = { 6, 4, 2, 1293 },
			["Champmage|raden"] = { 8, 2, 48, 1090 },
			["Hifukface|raden"] = { 6, 4, -2, 1292 },
			["Livekirkly|raden"] = { 4, 6, 26, 1438 },
			["Virtuoso|raden"] = { 7, 3, -13, 1131 },
			["Xandxr|raden"] = { 8, 2, 161, 1090 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1366 },
			["Shìftkey|raden"] = { 7, 2, 63, 1186 },
			["Butthuff|pagle"] = { 4, 4, 22, 1296 },
			["Maddlexie|pagle"] = { 5, 3, 10, 47 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1389 },
			["Wongers|raden"] = { 1, 7, -46, 1069 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 1006 },
			["Daddypompum|raden"] = { 2, 3, 26, 1307 },
			["Huntardspec|raden"] = { 4, 1, 40, 1203 },
			["Møonxz|raden"] = { 5, 0, 59, 106 },
			["Nurfmedk|raden"] = { 4, 1, 7, 38 },
			["Ordinary|galakras"] = { 4, 1, 52, 1221 },
			["Reckology|raden"] = { 4, 1, 9, 4 },
			["Spongeboby|pagle"] = { 2, 3, -21, 1307 },
			["Cconsequence|raden"] = { 4, 0, 29, 231 },
			["Champlock|raden"] = { 1, 3, -33, 1363 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 1208 },
			["Hazì|galakras"] = { 3, 1, 59, 1063 },
			["Immutt|pagle"] = { 2, 2, 38, 1111 },
			["Mwk|pagle"] = { 2, 2, -11, 1112 },
			["Bbatta|pagle"] = { 3, 0, 49, 1146 },
			["Creamx|raden"] = { 1, 2, -9, 1423 },
			["Isåbell|pagle"] = { 0, 3, -11, 1179 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1420 },
			["Spq|pagle"] = { 3, 0, 29, 1147 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1439 },
			["Blankisa|raden"] = { 0, 2, -8, 86 },
			["Delvina|raden"] = { 0, 2, -26, 1122 },
			["Musa|raden"] = { 2, 0, 42, 1070 },
			["Qwes|raden"] = { 0, 2, -30, 1366 },
			["Slumpfoo|raden"] = { 2, 0, 27, 1068 },
			["Statt|arugal-au"] = { 1, 1, -14, 1074 },
			["Teatable|raden"] = { 2, 0, 8, 1270 },
			["Absolutzero|nazgrim"] = { 0, 1, -7, 1006 },
			["Artlight|nazgrim"] = { 0, 1, -13, 1006 },
			["Boltboy|raden"] = { 1, 0, 4, 11 },
			["Dominis|lei-shen"] = { 1, 0, 4, 110 },
			["Eixilddam|pagle"] = { 1, 0, 7, 109 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 1051 },
			["Ginnette|raden"] = { 1, 0, 6, 106 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 258 },
			["Levixo|pagle"] = { 0, 1, -6, 1006 },
			["Mikaylaa|raden"] = { 0, 1, -16, 1054 },
			["Ngmi|pagle"] = { 0, 1, -5, 110 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 286 },
			["Protmain|raden"] = { 0, 1, -7, 109 },
		},
	},
}

