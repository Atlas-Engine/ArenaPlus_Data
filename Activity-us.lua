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
	built = 1797893986,
	builtText = "2026-12-21 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 51 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 78 },
			["Møonxz|raden"] = { 1, 0, 14, 106 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 51 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 78 },
			["Møonxz|raden"] = { 1, 0, 14, 106 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 4, 0, 29, 51 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 78 },
			["Møonxz|raden"] = { 1, 0, 14, 106 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 826 },
			["Dat|raden"] = { 15, 15, 69, 978 },
			["Fabermors|pagle"] = { 12, 17, 60, 1006 },
			["Fingrplay|raden"] = { 12, 17, 11, 1042 },
			["Lavablob|pagle"] = { 13, 15, -24, 826 },
			["Atreyuz|galakras"] = { 16, 9, 25, 1069 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 1067 },
			["Brètt|raden"] = { 2, 22, -13, 869 },
			["Zuragoo|pagle"] = { 13, 9, 28, 840 },
			["Jujubeanz|raden"] = { 9, 12, 28, 1022 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 956 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 826 },
			["Icarryhim|galakras"] = { 13, 4, 48, 864 },
			["Musician|raden"] = { 16, 1, 83, 1000 },
			["Stealurgirl|raden"] = { 16, 1, 83, 1000 },
			["Blankisa|raden"] = { 13, 3, 90, 1303 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1201 },
			["Jackelinc|pagle"] = { 5, 10, -66, 1420 },
			["Atiko|galakras"] = { 9, 5, 36, 841 },
			["Killshot|immerseus"] = { 8, 6, 10, 1224 },
			["Livekirkly|raden"] = { 7, 6, 51, 1257 },
			["Saintjuan|raden"] = { 8, 4, 32, 991 },
			["Mistyxo|raden"] = { 3, 8, -32, 1006 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 960 },
			["Apechamp|raden"] = { 6, 4, 2, 1113 },
			["Champmage|raden"] = { 8, 2, 48, 910 },
			["Hifukface|raden"] = { 6, 4, -2, 1112 },
			["Virtuoso|raden"] = { 7, 3, -13, 951 },
			["Xandxr|raden"] = { 8, 2, 161, 910 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1186 },
			["Shìftkey|raden"] = { 7, 2, 63, 1006 },
			["Butthuff|pagle"] = { 4, 4, 22, 1116 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1322 },
			["Prettigood|raden"] = { 5, 3, 0, 1316 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1209 },
			["Wongers|raden"] = { 1, 7, -46, 889 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 826 },
			["Ngmi|pagle"] = { 1, 5, -28, 1415 },
			["Protmain|raden"] = { 1, 5, -39, 1415 },
			["Daddypompum|raden"] = { 2, 3, 26, 1127 },
			["Huntardspec|raden"] = { 4, 1, 40, 1023 },
			["Ordinary|galakras"] = { 4, 1, 52, 1041 },
			["Spongeboby|pagle"] = { 2, 3, -21, 1127 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 826 },
			["Cconsequence|raden"] = { 4, 0, 29, 51 },
			["Champlock|raden"] = { 1, 3, -33, 1183 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 1028 },
			["Hazì|galakras"] = { 3, 1, 59, 883 },
			["Immutt|pagle"] = { 2, 2, 38, 931 },
			["Mwk|pagle"] = { 2, 2, -11, 932 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1295 },
			["Bbatta|pagle"] = { 3, 0, 49, 966 },
			["Creamx|raden"] = { 1, 2, -9, 1243 },
			["Cvs|raden"] = { 2, 1, 40, 1366 },
			["Imperïa|pagle"] = { 0, 3, -30, 1267 },
			["Isåbell|pagle"] = { 0, 3, -11, 999 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1240 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1314 },
			["Spq|pagle"] = { 3, 0, 29, 967 },
			["Vengance|raden"] = { 2, 1, 41, 1366 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1259 },
			["Deadlifta|pagle"] = { 2, 0, 23, 1421 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 1435 },
			["Delvina|raden"] = { 0, 2, -26, 942 },
			["Jimcramer|raden"] = { 0, 2, -28, 1282 },
			["Musa|raden"] = { 2, 0, 42, 890 },
			["Qwes|raden"] = { 0, 2, -30, 1186 },
			["Slumpfoo|raden"] = { 2, 0, 27, 888 },
			["Statt|arugal-au"] = { 1, 1, -14, 894 },
			["Teatable|raden"] = { 2, 0, 8, 1090 },
			["Artlight|nazgrim"] = { 0, 1, -13, 826 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 871 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 78 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1342 },
			["Levixo|pagle"] = { 0, 1, -6, 826 },
			["Mikaylaa|raden"] = { 0, 1, -16, 874 },
			["Møonxz|raden"] = { 1, 0, 14, 106 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 106 },
		},
	},
}

