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
	built = 1797883188,
	builtText = "2026-12-21 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 14, 17, -35, 646 },
			["Lavablob|pagle"] = { 13, 15, -24, 646 },
			["Brètt|raden"] = { 2, 22, -13, 689 },
			["Atiko|galakras"] = { 9, 5, 36, 661 },
			["Zuragoo|pagle"] = { 9, 5, 38, 660 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 646 },
			["Wongers|raden"] = { 1, 5, -27, 709 },
			["Miposhká|lei-shen"] = { 3, 2, 59, 646 },
			["Hazì|galakras"] = { 3, 1, 59, 703 },
			["Icarryhim|galakras"] = { 1, 2, -8, 684 },
			["Musa|raden"] = { 2, 0, 42, 710 },
			["Slumpfoo|raden"] = { 2, 0, 27, 708 },
			["Statt|arugal-au"] = { 1, 1, -14, 714 },
			["Absolutzero|nazgrim"] = { 0, 1, -7, 646 },
			["Artlight|nazgrim"] = { 0, 1, -13, 646 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 691 },
			["Levixo|pagle"] = { 0, 1, -6, 646 },
			["Mikaylaa|raden"] = { 0, 1, -16, 694 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 646 },
			["Dat|raden"] = { 15, 15, 69, 798 },
			["Fabermors|pagle"] = { 12, 17, 60, 826 },
			["Fingrplay|raden"] = { 12, 17, 11, 862 },
			["Lavablob|pagle"] = { 13, 15, -24, 646 },
			["Atreyuz|galakras"] = { 16, 9, 25, 889 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 887 },
			["Brètt|raden"] = { 2, 22, -13, 689 },
			["Zuragoo|pagle"] = { 13, 9, 28, 660 },
			["Jujubeanz|raden"] = { 9, 12, 28, 842 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 776 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 646 },
			["Icarryhim|galakras"] = { 13, 4, 48, 684 },
			["Musician|raden"] = { 16, 1, 83, 820 },
			["Stealurgirl|raden"] = { 16, 1, 83, 820 },
			["Blankisa|raden"] = { 13, 3, 90, 1123 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 1021 },
			["Jackelinc|pagle"] = { 5, 10, -66, 1241 },
			["Atiko|galakras"] = { 9, 5, 36, 661 },
			["Killshot|immerseus"] = { 8, 6, 10, 1044 },
			["Livekirkly|raden"] = { 7, 6, 51, 1078 },
			["Saintjuan|raden"] = { 8, 4, 32, 811 },
			["Mistyxo|raden"] = { 3, 8, -32, 826 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 780 },
			["Apechamp|raden"] = { 6, 4, 2, 933 },
			["Champmage|raden"] = { 8, 2, 48, 730 },
			["Hifukface|raden"] = { 6, 4, -2, 932 },
			["Virtuoso|raden"] = { 7, 3, -13, 771 },
			["Xandxr|raden"] = { 8, 2, 161, 730 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 1006 },
			["Shìftkey|raden"] = { 7, 2, 63, 826 },
			["Butthuff|pagle"] = { 4, 4, 22, 936 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1142 },
			["Prettigood|raden"] = { 5, 3, 0, 1136 },
			["Subzeroiq|raden"] = { 0, 8, -22, 1029 },
			["Wongers|raden"] = { 1, 7, -46, 709 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 646 },
			["Deedaniels|raden"] = { 6, 0, 39, 1271 },
			["Ngmi|pagle"] = { 1, 5, -28, 1235 },
			["Protmain|raden"] = { 1, 5, -39, 1235 },
			["Daddypompum|raden"] = { 2, 3, 26, 947 },
			["Huntardspec|raden"] = { 4, 1, 40, 843 },
			["Ordinary|galakras"] = { 4, 1, 52, 861 },
			["Spongeboby|pagle"] = { 2, 3, -21, 947 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 646 },
			["Champlock|raden"] = { 1, 3, -33, 1003 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 848 },
			["Hazì|galakras"] = { 3, 1, 59, 703 },
			["Immutt|pagle"] = { 2, 2, 38, 751 },
			["Mwk|pagle"] = { 2, 2, -11, 752 },
			["Nattywarrior|raden"] = { 4, 0, 25, 1115 },
			["Bbatta|pagle"] = { 3, 0, 49, 786 },
			["Creamx|raden"] = { 1, 2, -9, 1063 },
			["Cvs|raden"] = { 2, 1, 40, 1186 },
			["Imperïa|pagle"] = { 0, 3, -30, 1088 },
			["Isåbell|pagle"] = { 0, 3, -11, 819 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 1060 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1134 },
			["Spq|pagle"] = { 3, 0, 29, 787 },
			["Vengance|raden"] = { 2, 1, 41, 1186 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 1079 },
			["Deadlifta|pagle"] = { 2, 0, 23, 1241 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 1255 },
			["Delvina|raden"] = { 0, 2, -26, 762 },
			["Jimcramer|raden"] = { 0, 2, -28, 1102 },
			["Musa|raden"] = { 2, 0, 42, 710 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 1366 },
			["Qwes|raden"] = { 0, 2, -30, 1006 },
			["Slumpfoo|raden"] = { 2, 0, 27, 708 },
			["Statt|arugal-au"] = { 1, 1, -14, 714 },
			["Teatable|raden"] = { 2, 0, 8, 910 },
			["Artlight|nazgrim"] = { 0, 1, -13, 646 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 691 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1162 },
			["Levixo|pagle"] = { 0, 1, -6, 646 },
			["Mikaylaa|raden"] = { 0, 1, -16, 694 },
		},
	},
}

