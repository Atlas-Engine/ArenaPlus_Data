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
	built = 1797886787,
	builtText = "2026-12-21 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 14, 17, -35, 706 },
			["Lavablob|pagle"] = { 13, 15, -24, 706 },
			["Zuragoo|pagle"] = { 9, 5, 38, 720 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 706 },
			["Miposhká|lei-shen"] = { 3, 2, 59, 706 },
			["Absolutzero|nazgrim"] = { 0, 1, -7, 706 },
			["Artlight|nazgrim"] = { 0, 1, -13, 706 },
			["Levixo|pagle"] = { 0, 1, -6, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 706 },
			["Dat|raden"] = { 15, 15, 69, 858 },
			["Fabermors|pagle"] = { 12, 17, 60, 886 },
			["Fingrplay|raden"] = { 12, 17, 11, 922 },
			["Lavablob|pagle"] = { 13, 15, -24, 706 },
			["Atreyuz|galakras"] = { 16, 9, 25, 949 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 947 },
			["Brètt|raden"] = { 2, 22, -13, 749 },
			["Zuragoo|pagle"] = { 13, 9, 28, 720 },
			["Jujubeanz|raden"] = { 9, 12, 28, 902 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 836 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 706 },
			["Icarryhim|galakras"] = { 13, 4, 48, 744 },
			["Musician|raden"] = { 16, 1, 83, 880 },
			["Stealurgirl|raden"] = { 16, 1, 83, 880 },
			["Blankisa|raden"] = { 13, 3, 90, 1183 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1081 },
			["Jackelinc|pagle"] = { 5, 10, -66, 1301 },
			["Atiko|galakras"] = { 9, 5, 36, 721 },
			["Killshot|immerseus"] = { 8, 6, 10, 1104 },
			["Livekirkly|raden"] = { 7, 6, 51, 1138 },
			["Saintjuan|raden"] = { 8, 4, 32, 871 },
			["Mistyxo|raden"] = { 3, 8, -32, 886 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 840 },
			["Apechamp|raden"] = { 6, 4, 2, 993 },
			["Champmage|raden"] = { 8, 2, 48, 790 },
			["Hifukface|raden"] = { 6, 4, -2, 992 },
			["Virtuoso|raden"] = { 7, 3, -13, 831 },
			["Xandxr|raden"] = { 8, 2, 161, 790 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1066 },
			["Shìftkey|raden"] = { 7, 2, 63, 886 },
			["Butthuff|pagle"] = { 4, 4, 22, 996 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1202 },
			["Prettigood|raden"] = { 5, 3, 0, 1196 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1089 },
			["Wongers|raden"] = { 1, 7, -46, 769 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 706 },
			["Deedaniels|raden"] = { 6, 0, 39, 1331 },
			["Ngmi|pagle"] = { 1, 5, -28, 1295 },
			["Protmain|raden"] = { 1, 5, -39, 1295 },
			["Daddypompum|raden"] = { 2, 3, 26, 1007 },
			["Huntardspec|raden"] = { 4, 1, 40, 903 },
			["Ordinary|galakras"] = { 4, 1, 52, 921 },
			["Spongeboby|pagle"] = { 2, 3, -21, 1007 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 706 },
			["Champlock|raden"] = { 1, 3, -33, 1063 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 908 },
			["Hazì|galakras"] = { 3, 1, 59, 763 },
			["Immutt|pagle"] = { 2, 2, 38, 811 },
			["Mwk|pagle"] = { 2, 2, -11, 812 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1175 },
			["Bbatta|pagle"] = { 3, 0, 49, 846 },
			["Creamx|raden"] = { 1, 2, -9, 1123 },
			["Cvs|raden"] = { 2, 1, 40, 1246 },
			["Imperïa|pagle"] = { 0, 3, -30, 1148 },
			["Isåbell|pagle"] = { 0, 3, -11, 879 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1120 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1194 },
			["Spq|pagle"] = { 3, 0, 29, 847 },
			["Vengance|raden"] = { 2, 1, 41, 1246 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1139 },
			["Deadlifta|pagle"] = { 2, 0, 23, 1301 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 1315 },
			["Delvina|raden"] = { 0, 2, -26, 822 },
			["Jimcramer|raden"] = { 0, 2, -28, 1162 },
			["Musa|raden"] = { 2, 0, 42, 770 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 1426 },
			["Qwes|raden"] = { 0, 2, -30, 1066 },
			["Slumpfoo|raden"] = { 2, 0, 27, 768 },
			["Statt|arugal-au"] = { 1, 1, -14, 774 },
			["Teatable|raden"] = { 2, 0, 8, 970 },
			["Artlight|nazgrim"] = { 0, 1, -13, 706 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 751 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1222 },
			["Levixo|pagle"] = { 0, 1, -6, 706 },
			["Mikaylaa|raden"] = { 0, 1, -16, 754 },
		},
	},
}

