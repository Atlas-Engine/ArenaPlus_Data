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
	built = 1797901188,
	builtText = "2026-12-21 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møonxz|raden"] = { 4, 0, 45, 46 },
			["Blankisa|raden"] = { 0, 2, -8, 26 },
			["Dominis|lei-shen"] = { 1, 0, 4, 50 },
			["Eixilddam|pagle"] = { 1, 0, 7, 49 },
			["Ginnette|raden"] = { 1, 0, 6, 46 },
			["Ngmi|pagle"] = { 0, 1, -5, 50 },
			["Protmain|raden"] = { 0, 1, -7, 49 },
			["Saintjuan|raden"] = { 1, 0, 7, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 171 },
			["Møonxz|raden"] = { 4, 0, 45, 46 },
			["Blankisa|raden"] = { 0, 2, -8, 26 },
			["Dominis|lei-shen"] = { 1, 0, 4, 50 },
			["Eixilddam|pagle"] = { 1, 0, 7, 49 },
			["Ginnette|raden"] = { 1, 0, 6, 46 },
			["Ngmi|pagle"] = { 0, 1, -5, 50 },
			["Protmain|raden"] = { 0, 1, -7, 49 },
			["Saintjuan|raden"] = { 1, 0, 7, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møonxz|raden"] = { 5, 0, 59, 46 },
			["Cconsequence|raden"] = { 4, 0, 29, 171 },
			["Blankisa|raden"] = { 0, 2, -8, 26 },
			["Dominis|lei-shen"] = { 1, 0, 4, 50 },
			["Eixilddam|pagle"] = { 1, 0, 7, 49 },
			["Ginnette|raden"] = { 1, 0, 6, 46 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 198 },
			["Ngmi|pagle"] = { 0, 1, -5, 50 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 226 },
			["Protmain|raden"] = { 0, 1, -7, 49 },
			["Saintjuan|raden"] = { 1, 0, 7, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møonxz|raden"] = { 5, 0, 59, 46 },
			["Cconsequence|raden"] = { 4, 0, 29, 171 },
			["Blankisa|raden"] = { 0, 2, -8, 26 },
			["Dominis|lei-shen"] = { 1, 0, 4, 50 },
			["Eixilddam|pagle"] = { 1, 0, 7, 49 },
			["Ginnette|raden"] = { 1, 0, 6, 46 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 198 },
			["Ngmi|pagle"] = { 0, 1, -5, 50 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 226 },
			["Protmain|raden"] = { 0, 1, -7, 49 },
			["Saintjuan|raden"] = { 1, 0, 7, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 946 },
			["Dat|raden"] = { 15, 15, 69, 1098 },
			["Fabermors|pagle"] = { 12, 17, 60, 1126 },
			["Fingrplay|raden"] = { 12, 17, 11, 1162 },
			["Lavablob|pagle"] = { 13, 15, -24, 946 },
			["Atreyuz|galakras"] = { 16, 9, 25, 1189 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 1187 },
			["Brètt|raden"] = { 2, 22, -13, 989 },
			["Zuragoo|pagle"] = { 13, 9, 28, 960 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 1076 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 946 },
			["Icarryhim|galakras"] = { 13, 4, 48, 984 },
			["Musician|raden"] = { 16, 1, 83, 1120 },
			["Stealurgirl|raden"] = { 16, 1, 83, 1120 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1321 },
			["Atiko|galakras"] = { 9, 5, 36, 961 },
			["Killshot|immerseus"] = { 8, 6, 10, 1344 },
			["Jujubeanz|raden"] = { 3, 10, -21, 1142 },
			["Saintjuan|raden"] = { 9, 4, 39, 46 },
			["Mistyxo|raden"] = { 3, 8, -32, 1126 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 1080 },
			["Apechamp|raden"] = { 6, 4, 2, 1233 },
			["Champmage|raden"] = { 8, 2, 48, 1030 },
			["Hifukface|raden"] = { 6, 4, -2, 1232 },
			["Livekirkly|raden"] = { 4, 6, 26, 1378 },
			["Virtuoso|raden"] = { 7, 3, -13, 1071 },
			["Xandxr|raden"] = { 8, 2, 161, 1030 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1306 },
			["Shìftkey|raden"] = { 7, 2, 63, 1126 },
			["Butthuff|pagle"] = { 4, 4, 22, 1236 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1329 },
			["Wongers|raden"] = { 1, 7, -46, 1009 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 946 },
			["Blankisa|raden"] = { 2, 3, -14, 26 },
			["Daddypompum|raden"] = { 2, 3, 26, 1247 },
			["Huntardspec|raden"] = { 4, 1, 40, 1143 },
			["Møonxz|raden"] = { 5, 0, 59, 46 },
			["Ordinary|galakras"] = { 4, 1, 52, 1161 },
			["Spongeboby|pagle"] = { 2, 3, -21, 1247 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 946 },
			["Cconsequence|raden"] = { 4, 0, 29, 171 },
			["Champlock|raden"] = { 1, 3, -33, 1303 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 1148 },
			["Hazì|galakras"] = { 3, 1, 59, 1003 },
			["Immutt|pagle"] = { 2, 2, 38, 1051 },
			["Mwk|pagle"] = { 2, 2, -11, 1052 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1415 },
			["Prettigood|raden"] = { 3, 1, 0, 1436 },
			["Bbatta|pagle"] = { 3, 0, 49, 1086 },
			["Creamx|raden"] = { 1, 2, -9, 1363 },
			["Imperïa|pagle"] = { 0, 3, -30, 1388 },
			["Isåbell|pagle"] = { 0, 3, -11, 1119 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1360 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1434 },
			["Spq|pagle"] = { 3, 0, 29, 1087 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1379 },
			["Delvina|raden"] = { 0, 2, -26, 1062 },
			["Jimcramer|raden"] = { 0, 2, -28, 1402 },
			["Musa|raden"] = { 2, 0, 42, 1010 },
			["Qwes|raden"] = { 0, 2, -30, 1306 },
			["Slumpfoo|raden"] = { 2, 0, 27, 1008 },
			["Statt|arugal-au"] = { 1, 1, -14, 1014 },
			["Teatable|raden"] = { 2, 0, 8, 1210 },
			["Artlight|nazgrim"] = { 0, 1, -13, 946 },
			["Dominis|lei-shen"] = { 1, 0, 4, 50 },
			["Eixilddam|pagle"] = { 1, 0, 7, 49 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 991 },
			["Ginnette|raden"] = { 1, 0, 6, 46 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 198 },
			["Levixo|pagle"] = { 0, 1, -6, 946 },
			["Mikaylaa|raden"] = { 0, 1, -16, 994 },
			["Ngmi|pagle"] = { 0, 1, -5, 50 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 226 },
			["Protmain|raden"] = { 0, 1, -7, 49 },
		},
	},
}

