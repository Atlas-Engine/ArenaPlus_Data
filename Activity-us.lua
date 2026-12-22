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
	built = 1797897585,
	builtText = "2026-12-21 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 111 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 138 },
			["Møonxz|raden"] = { 1, 0, 14, 166 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 111 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 138 },
			["Møonxz|raden"] = { 1, 0, 14, 166 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 111 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 138 },
			["Møonxz|raden"] = { 1, 0, 14, 166 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 886 },
			["Dat|raden"] = { 15, 15, 69, 1038 },
			["Fabermors|pagle"] = { 12, 17, 60, 1066 },
			["Fingrplay|raden"] = { 12, 17, 11, 1102 },
			["Lavablob|pagle"] = { 13, 15, -24, 886 },
			["Atreyuz|galakras"] = { 16, 9, 25, 1129 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 1127 },
			["Brètt|raden"] = { 2, 22, -13, 929 },
			["Zuragoo|pagle"] = { 13, 9, 28, 900 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 1016 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 886 },
			["Icarryhim|galakras"] = { 13, 4, 48, 924 },
			["Musician|raden"] = { 16, 1, 83, 1060 },
			["Stealurgirl|raden"] = { 16, 1, 83, 1060 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1261 },
			["Atiko|galakras"] = { 9, 5, 36, 901 },
			["Killshot|immerseus"] = { 8, 6, 10, 1284 },
			["Jujubeanz|raden"] = { 3, 10, -21, 1082 },
			["Livekirkly|raden"] = { 7, 6, 51, 1317 },
			["Saintjuan|raden"] = { 8, 4, 32, 1051 },
			["Mistyxo|raden"] = { 3, 8, -32, 1066 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 1020 },
			["Apechamp|raden"] = { 6, 4, 2, 1173 },
			["Champmage|raden"] = { 8, 2, 48, 970 },
			["Hifukface|raden"] = { 6, 4, -2, 1172 },
			["Virtuoso|raden"] = { 7, 3, -13, 1011 },
			["Xandxr|raden"] = { 8, 2, 161, 970 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1246 },
			["Shìftkey|raden"] = { 7, 2, 63, 1066 },
			["Butthuff|pagle"] = { 4, 4, 22, 1176 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1382 },
			["Prettigood|raden"] = { 5, 3, 0, 1376 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1269 },
			["Wongers|raden"] = { 1, 7, -46, 949 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 886 },
			["Daddypompum|raden"] = { 2, 3, 26, 1187 },
			["Huntardspec|raden"] = { 4, 1, 40, 1083 },
			["Ordinary|galakras"] = { 4, 1, 52, 1101 },
			["Spongeboby|pagle"] = { 2, 3, -21, 1187 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 886 },
			["Cconsequence|raden"] = { 4, 0, 29, 111 },
			["Champlock|raden"] = { 1, 3, -33, 1243 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 1088 },
			["Hazì|galakras"] = { 3, 1, 59, 943 },
			["Immutt|pagle"] = { 2, 2, 38, 991 },
			["Mwk|pagle"] = { 2, 2, -11, 992 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1355 },
			["Bbatta|pagle"] = { 3, 0, 49, 1026 },
			["Blankisa|raden"] = { 2, 1, -6, 1363 },
			["Creamx|raden"] = { 1, 2, -9, 1303 },
			["Cvs|raden"] = { 2, 1, 40, 1426 },
			["Imperïa|pagle"] = { 0, 3, -30, 1327 },
			["Isåbell|pagle"] = { 0, 3, -11, 1059 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1300 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1374 },
			["Spq|pagle"] = { 3, 0, 29, 1027 },
			["Vengance|raden"] = { 2, 1, 41, 1426 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1319 },
			["Delvina|raden"] = { 0, 2, -26, 1002 },
			["Jimcramer|raden"] = { 0, 2, -28, 1342 },
			["Musa|raden"] = { 2, 0, 42, 950 },
			["Qwes|raden"] = { 0, 2, -30, 1246 },
			["Slumpfoo|raden"] = { 2, 0, 27, 948 },
			["Statt|arugal-au"] = { 1, 1, -14, 954 },
			["Teatable|raden"] = { 2, 0, 8, 1150 },
			["Artlight|nazgrim"] = { 0, 1, -13, 886 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 931 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 138 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1402 },
			["Levixo|pagle"] = { 0, 1, -6, 886 },
			["Mikaylaa|raden"] = { 0, 1, -16, 934 },
			["Møonxz|raden"] = { 1, 0, 14, 166 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 166 },
		},
	},
}

