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
	built = 1797879586,
	builtText = "2026-12-21 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 14, 17, -35, 586 },
			["Lavablob|pagle"] = { 13, 15, -24, 586 },
			["Brètt|raden"] = { 2, 22, -13, 629 },
			["Atiko|galakras"] = { 9, 5, 36, 601 },
			["Zuragoo|pagle"] = { 9, 5, 38, 600 },
			["Champmage|raden"] = { 8, 2, 48, 670 },
			["Xandxr|raden"] = { 8, 2, 161, 670 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 586 },
			["Wongers|raden"] = { 1, 5, -27, 649 },
			["Fakeamiris|benediction"] = { 3, 2, 62, 716 },
			["Miposhká|lei-shen"] = { 3, 2, 59, 586 },
			["Virtuoso|raden"] = { 3, 2, -21, 711 },
			["Hazì|galakras"] = { 3, 1, 59, 643 },
			["Immutt|pagle"] = { 2, 2, 38, 691 },
			["Mwk|pagle"] = { 2, 2, -11, 692 },
			["Icarryhim|galakras"] = { 1, 2, -8, 624 },
			["Delvina|raden"] = { 0, 2, -26, 702 },
			["Musa|raden"] = { 2, 0, 42, 650 },
			["Slumpfoo|raden"] = { 2, 0, 27, 648 },
			["Statt|arugal-au"] = { 1, 1, -14, 654 },
			["Absolutzero|nazgrim"] = { 0, 1, -7, 586 },
			["Artlight|nazgrim"] = { 0, 1, -13, 586 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 631 },
			["Levixo|pagle"] = { 0, 1, -6, 586 },
			["Mikaylaa|raden"] = { 0, 1, -16, 634 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 586 },
			["Dat|raden"] = { 15, 15, 69, 738 },
			["Fabermors|pagle"] = { 12, 17, 60, 766 },
			["Fingrplay|raden"] = { 12, 17, 11, 802 },
			["Lavablob|pagle"] = { 13, 15, -24, 586 },
			["Atreyuz|galakras"] = { 16, 9, 25, 829 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 827 },
			["Brètt|raden"] = { 2, 22, -13, 629 },
			["Zuragoo|pagle"] = { 13, 9, 28, 600 },
			["Jujubeanz|raden"] = { 9, 12, 28, 782 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 716 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 586 },
			["Icarryhim|galakras"] = { 13, 4, 48, 624 },
			["Musician|raden"] = { 16, 1, 83, 760 },
			["Stealurgirl|raden"] = { 16, 1, 83, 760 },
			["Blankisa|raden"] = { 13, 3, 90, 1063 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 961 },
			["Jackelinc|pagle"] = { 5, 10, -66, 1180 },
			["Atiko|galakras"] = { 9, 5, 36, 601 },
			["Killshot|immerseus"] = { 8, 6, 10, 984 },
			["Livekirkly|raden"] = { 7, 6, 51, 1017 },
			["Saintjuan|raden"] = { 8, 4, 32, 751 },
			["Mistyxo|raden"] = { 3, 8, -32, 766 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 720 },
			["Apechamp|raden"] = { 6, 4, 2, 873 },
			["Champmage|raden"] = { 8, 2, 48, 670 },
			["Hifukface|raden"] = { 6, 4, -2, 872 },
			["Virtuoso|raden"] = { 7, 3, -13, 711 },
			["Xandxr|raden"] = { 8, 2, 161, 670 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 946 },
			["Shìftkey|raden"] = { 7, 2, 63, 766 },
			["Butthuff|pagle"] = { 4, 4, 22, 876 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1082 },
			["Prettigood|raden"] = { 5, 3, 0, 1076 },
			["Subzeroiq|raden"] = { 0, 8, -22, 969 },
			["Wongers|raden"] = { 1, 7, -46, 649 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 586 },
			["Deedaniels|raden"] = { 6, 0, 39, 1211 },
			["Ngmi|pagle"] = { 1, 5, -28, 1175 },
			["Protmain|raden"] = { 1, 5, -39, 1175 },
			["Daddypompum|raden"] = { 2, 3, 26, 887 },
			["Huntardspec|raden"] = { 4, 1, 40, 783 },
			["Ordinary|galakras"] = { 4, 1, 52, 801 },
			["Spongeboby|pagle"] = { 2, 3, -21, 887 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 586 },
			["Champlock|raden"] = { 1, 3, -33, 943 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 788 },
			["Hazì|galakras"] = { 3, 1, 59, 643 },
			["Immutt|pagle"] = { 2, 2, 38, 691 },
			["Mwk|pagle"] = { 2, 2, -11, 692 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1055 },
			["Bbatta|pagle"] = { 3, 0, 49, 726 },
			["Creamx|raden"] = { 1, 2, -9, 1003 },
			["Cvs|raden"] = { 2, 1, 40, 1126 },
			["Imperïa|pagle"] = { 0, 3, -30, 1027 },
			["Isåbell|pagle"] = { 0, 3, -11, 759 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1000 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1074 },
			["Spq|pagle"] = { 3, 0, 29, 727 },
			["Vengance|raden"] = { 2, 1, 41, 1126 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1019 },
			["Deadlifta|pagle"] = { 2, 0, 23, 1181 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 1195 },
			["Delvina|raden"] = { 0, 2, -26, 702 },
			["Jimcramer|raden"] = { 0, 2, -28, 1042 },
			["Musa|raden"] = { 2, 0, 42, 650 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 1306 },
			["Qwes|raden"] = { 0, 2, -30, 946 },
			["Slumpfoo|raden"] = { 2, 0, 27, 648 },
			["Statt|arugal-au"] = { 1, 1, -14, 654 },
			["Teatable|raden"] = { 2, 0, 8, 850 },
			["Artlight|nazgrim"] = { 0, 1, -13, 586 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 631 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1102 },
			["Levixo|pagle"] = { 0, 1, -6, 586 },
			["Mikaylaa|raden"] = { 0, 1, -16, 634 },
		},
	},
}

