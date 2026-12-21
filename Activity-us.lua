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
	built = 1797875990,
	builtText = "2026-12-21 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 526 },
			["Dat|raden"] = { 15, 15, 69, 678 },
			["Lavablob|pagle"] = { 13, 15, -24, 526 },
			["Brètt|raden"] = { 2, 22, -13, 569 },
			["Fabermors|pagle"] = { 9, 15, 13, 706 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 656 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 526 },
			["Zuragoo|pagle"] = { 11, 8, 20, 540 },
			["Atiko|galakras"] = { 9, 5, 36, 541 },
			["Mistyxo|raden"] = { 3, 8, -32, 706 },
			["Champmage|raden"] = { 8, 2, 48, 610 },
			["Xandxr|raden"] = { 8, 2, 161, 610 },
			["Shìftkey|raden"] = { 7, 2, 63, 706 },
			["Wongers|raden"] = { 1, 7, -46, 589 },
			["Äñtòñçhígûrh|raden"] = { 5, 2, -9, 660 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 526 },
			["Virtuoso|raden"] = { 5, 2, -9, 651 },
			["Hazì|galakras"] = { 3, 1, 59, 583 },
			["Immutt|pagle"] = { 2, 2, 38, 631 },
			["Mwk|pagle"] = { 2, 2, -11, 632 },
			["Bbatta|pagle"] = { 3, 0, 49, 666 },
			["Icarryhim|galakras"] = { 1, 2, -8, 564 },
			["Isåbell|pagle"] = { 0, 3, -11, 699 },
			["Saintjuan|raden"] = { 0, 3, -25, 691 },
			["Spq|pagle"] = { 3, 0, 29, 667 },
			["Delvina|raden"] = { 0, 2, -26, 642 },
			["Musa|raden"] = { 2, 0, 42, 590 },
			["Slumpfoo|raden"] = { 2, 0, 27, 588 },
			["Statt|arugal-au"] = { 1, 1, -14, 594 },
			["Absolutzero|nazgrim"] = { 0, 1, -7, 526 },
			["Artlight|nazgrim"] = { 0, 1, -13, 526 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 571 },
			["Levixo|pagle"] = { 0, 1, -6, 526 },
			["Mikaylaa|raden"] = { 0, 1, -16, 574 },
			["Musician|raden"] = { 1, 0, 5, 700 },
			["Stealurgirl|raden"] = { 1, 0, 5, 700 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 28, 30, 40, 526 },
			["Dat|raden"] = { 15, 15, 69, 678 },
			["Fabermors|pagle"] = { 12, 17, 60, 706 },
			["Fingrplay|raden"] = { 12, 17, 11, 742 },
			["Lavablob|pagle"] = { 13, 15, -24, 526 },
			["Atreyuz|galakras"] = { 16, 9, 25, 769 },
			["Dankenbrew|lei-shen"] = { 16, 9, 25, 767 },
			["Brètt|raden"] = { 2, 22, -13, 569 },
			["Zuragoo|pagle"] = { 13, 9, 28, 540 },
			["Jujubeanz|raden"] = { 9, 12, 28, 722 },
			["Fakeamiris|benediction"] = { 8, 11, 314, 656 },
			["Miposhká|lei-shen"] = { 8, 11, 236, 526 },
			["Icarryhim|galakras"] = { 13, 4, 48, 564 },
			["Jackelinc|pagle"] = { 5, 12, -70, 1121 },
			["Musician|raden"] = { 16, 1, 83, 700 },
			["Stealurgirl|raden"] = { 16, 1, 83, 700 },
			["Blankisa|raden"] = { 13, 3, 90, 1003 },
			["Daburghcuz|pagle"] = { 8, 7, -7, 901 },
			["Atiko|galakras"] = { 9, 5, 36, 541 },
			["Killshot|immerseus"] = { 8, 6, 10, 924 },
			["Livekirkly|raden"] = { 7, 6, 51, 958 },
			["Saintjuan|raden"] = { 8, 4, 32, 691 },
			["Mistyxo|raden"] = { 3, 8, -32, 706 },
			["Äñtòñçhígûrh|raden"] = { 7, 3, -13, 660 },
			["Apechamp|raden"] = { 6, 4, 2, 813 },
			["Champmage|raden"] = { 8, 2, 48, 610 },
			["Hifukface|raden"] = { 6, 4, -2, 812 },
			["Virtuoso|raden"] = { 7, 3, -13, 651 },
			["Xandxr|raden"] = { 8, 2, 161, 610 },
			["Nebupeach|nazgrim"] = { 8, 1, 72, 886 },
			["Shìftkey|raden"] = { 7, 2, 63, 706 },
			["Butthuff|pagle"] = { 4, 4, 22, 816 },
			["Jimmyjunya|raden"] = { 5, 3, -7, 1022 },
			["Prettigood|raden"] = { 5, 3, 0, 1016 },
			["Subzeroiq|raden"] = { 0, 8, -22, 909 },
			["Wongers|raden"] = { 1, 7, -46, 589 },
			["Holidayhamii|pagle"] = { 2, 5, -11, 526 },
			["Deedaniels|raden"] = { 6, 0, 39, 1151 },
			["Ngmi|pagle"] = { 1, 5, -28, 1115 },
			["Protmain|raden"] = { 1, 5, -39, 1115 },
			["Daddypompum|raden"] = { 2, 3, 26, 827 },
			["Huntardspec|raden"] = { 4, 1, 40, 723 },
			["Ordinary|galakras"] = { 4, 1, 52, 741 },
			["Spongeboby|pagle"] = { 2, 3, -21, 827 },
			["Absolutzero|nazgrim"] = { 2, 2, -1, 526 },
			["Champlock|raden"] = { 1, 3, -33, 883 },
			["Dankenshroom|lei-shen"] = { 1, 3, -10, 728 },
			["Hazì|galakras"] = { 3, 1, 59, 583 },
			["Immutt|pagle"] = { 2, 2, 38, 631 },
			["Mwk|pagle"] = { 2, 2, -11, 632 },
			["Nattywarrior|raden"] = { 4, 0, 25, 995 },
			["Bbatta|pagle"] = { 3, 0, 49, 666 },
			["Creamx|raden"] = { 1, 2, -9, 943 },
			["Cvs|raden"] = { 2, 1, 40, 1066 },
			["Imperïa|pagle"] = { 0, 3, -30, 968 },
			["Isåbell|pagle"] = { 0, 3, -11, 699 },
			["Juicedaddy|pagle"] = { 1, 2, -10, 940 },
			["Onëshotwar|raden"] = { 0, 3, 0, 1014 },
			["Spq|pagle"] = { 3, 0, 29, 667 },
			["Vengance|raden"] = { 2, 1, 41, 1066 },
			["Vseraphim|immerseus"] = { 0, 3, -30, 959 },
			["Deadlifta|pagle"] = { 2, 0, 23, 1121 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 18, 1135 },
			["Delvina|raden"] = { 0, 2, -26, 642 },
			["Haileyy|raden"] = { 0, 2, 0, 1405 },
			["Jimcramer|raden"] = { 0, 2, -28, 982 },
			["Musa|raden"] = { 2, 0, 42, 590 },
			["Nurfthemonk|raden"] = { 2, 0, 8, 1246 },
			["Qwes|raden"] = { 0, 2, -30, 886 },
			["Slumpfoo|raden"] = { 2, 0, 27, 588 },
			["Statt|arugal-au"] = { 1, 1, -14, 594 },
			["Tamerac|raden"] = { 2, 0, 4, 1412 },
			["Teatable|raden"] = { 2, 0, 8, 790 },
			["Artlight|nazgrim"] = { 0, 1, -13, 526 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 571 },
			["Killstrike|immerseus"] = { 0, 1, -3, 1042 },
			["Levixo|pagle"] = { 0, 1, -6, 526 },
			["Mikaylaa|raden"] = { 0, 1, -16, 574 },
		},
	},
}

