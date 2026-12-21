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
	built = 1797890388,
	builtText = "2026-12-21 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Imgnomingit|pagle"] = { 0, 1, 0, 18 },
			["Møonxz|raden"] = { 1, 0, 14, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Imgnomingit|pagle"] = { 0, 1, 0, 18 },
			["Møonxz|raden"] = { 1, 0, 14, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Imgnomingit|pagle"] = { 0, 1, 0, 18 },
			["Møonxz|raden"] = { 1, 0, 14, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Imgnomingit|pagle"] = { 0, 1, 0, 18 },
			["Møonxz|raden"] = { 1, 0, 14, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 766 },
			["Dat|raden"] = { 15, 15, 69, 918 },
			["Fabermors|pagle"] = { 12, 17, 60, 946 },
			["Fingrplay|raden"] = { 12, 17, 11, 982 },
			["Lavablob|pagle"] = { 13, 15, -24, 766 },
			["Atreyuz|galakras"] = { 16, 9, 25, 1009 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 1007 },
			["Brètt|raden"] = { 2, 22, -13, 809 },
			["Zuragoo|pagle"] = { 13, 9, 28, 780 },
			["Jujubeanz|raden"] = { 9, 12, 28, 962 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 896 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 766 },
			["Icarryhim|galakras"] = { 13, 4, 48, 804 },
			["Musician|raden"] = { 16, 1, 83, 940 },
			["Stealurgirl|raden"] = { 16, 1, 83, 940 },
			["Blankisa|raden"] = { 13, 3, 90, 1243 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1141 },
			["Jackelinc|pagle"] = { 5, 10, -66, 1361 },
			["Atiko|galakras"] = { 9, 5, 36, 781 },
			["Killshot|immerseus"] = { 8, 6, 10, 1164 },
			["Livekirkly|raden"] = { 7, 6, 51, 1198 },
			["Saintjuan|raden"] = { 8, 4, 32, 931 },
			["Mistyxo|raden"] = { 3, 8, -32, 946 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 900 },
			["Apechamp|raden"] = { 6, 4, 2, 1053 },
			["Champmage|raden"] = { 8, 2, 48, 850 },
			["Hifukface|raden"] = { 6, 4, -2, 1052 },
			["Virtuoso|raden"] = { 7, 3, -13, 891 },
			["Xandxr|raden"] = { 8, 2, 161, 850 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1126 },
			["Shìftkey|raden"] = { 7, 2, 63, 946 },
			["Butthuff|pagle"] = { 4, 4, 22, 1056 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1262 },
			["Prettigood|raden"] = { 5, 3, 0, 1256 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1149 },
			["Wongers|raden"] = { 1, 7, -46, 829 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 766 },
			["Deedaniels|raden"] = { 6, 0, 39, 1391 },
			["Ngmi|pagle"] = { 1, 5, -28, 1355 },
			["Protmain|raden"] = { 1, 5, -39, 1355 },
			["Daddypompum|raden"] = { 2, 3, 26, 1067 },
			["Huntardspec|raden"] = { 4, 1, 40, 963 },
			["Ordinary|galakras"] = { 4, 1, 52, 981 },
			["Spongeboby|pagle"] = { 2, 3, -21, 1067 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 766 },
			["Champlock|raden"] = { 1, 3, -33, 1123 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 968 },
			["Hazì|galakras"] = { 3, 1, 59, 823 },
			["Immutt|pagle"] = { 2, 2, 38, 871 },
			["Mwk|pagle"] = { 2, 2, -11, 872 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1235 },
			["Bbatta|pagle"] = { 3, 0, 49, 906 },
			["Creamx|raden"] = { 1, 2, -9, 1183 },
			["Cvs|raden"] = { 2, 1, 40, 1306 },
			["Imperïa|pagle"] = { 0, 3, -30, 1208 },
			["Isåbell|pagle"] = { 0, 3, -11, 939 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1180 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1254 },
			["Spq|pagle"] = { 3, 0, 29, 907 },
			["Vengance|raden"] = { 2, 1, 41, 1306 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1199 },
			["Deadlifta|pagle"] = { 2, 0, 23, 1361 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 1375 },
			["Delvina|raden"] = { 0, 2, -26, 882 },
			["Jimcramer|raden"] = { 0, 2, -28, 1222 },
			["Musa|raden"] = { 2, 0, 42, 830 },
			["Qwes|raden"] = { 0, 2, -30, 1126 },
			["Slumpfoo|raden"] = { 2, 0, 27, 828 },
			["Statt|arugal-au"] = { 1, 1, -14, 834 },
			["Teatable|raden"] = { 2, 0, 8, 1030 },
			["Artlight|nazgrim"] = { 0, 1, -13, 766 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 811 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 18 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1282 },
			["Levixo|pagle"] = { 0, 1, -6, 766 },
			["Mikaylaa|raden"] = { 0, 1, -16, 814 },
			["Møonxz|raden"] = { 1, 0, 14, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 46 },
		},
	},
}

