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
	built = 1796939989,
	builtText = "2026-12-10 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 8, 0, 33, 46 },
			["Sheerwill|pagle"] = { 7, 0, 19, 46 },
			["Jung|immerseus"] = { 1, 2, 9, 60 },
			["Regd|nazgrim"] = { 1, 2, -8, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 9, 0, 35, 46 },
			["Sheerwill|pagle"] = { 7, 0, 19, 46 },
			["Jung|immerseus"] = { 1, 2, 9, 60 },
			["Regd|nazgrim"] = { 1, 2, -8, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 9, 0, 35, 46 },
			["Sheerwill|pagle"] = { 7, 0, 19, 46 },
			["Drogon|immerseus"] = { 0, 5, -28, 198 },
			["Gomorrh|raden"] = { 5, 0, 81, 197 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 198 },
			["Jung|immerseus"] = { 1, 2, 9, 60 },
			["Regd|nazgrim"] = { 1, 2, -8, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 9, 0, 35, 46 },
			["Sheerwill|pagle"] = { 7, 0, 19, 46 },
			["Crepes|pagle"] = { 2, 4, 3, 586 },
			["Lunchmeat|nazgrim"] = { 1, 5, -14, 586 },
			["Statticw|arugal-au"] = { 6, 0, 26, 719 },
			["Zuragoo|pagle"] = { 1, 5, -17, 592 },
			["Drogon|immerseus"] = { 0, 5, -28, 198 },
			["Gomorrh|raden"] = { 5, 0, 81, 197 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 198 },
			["Codiplay|pagle"] = { 2, 1, 10, 663 },
			["Jung|immerseus"] = { 1, 2, 9, 60 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 663 },
			["Regd|nazgrim"] = { 1, 2, -8, 46 },
			["Stattic|arugal-au"] = { 0, 1, -18, 698 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 23, 29, 56, 1085 },
			["Møønzx|galakras"] = { 22, 4, 67, 46 },
			["Atreyuz|galakras"] = { 10, 13, -40, 927 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 925 },
			["Lunchmeat|nazgrim"] = { 5, 17, -17, 586 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 764 },
			["Reckology|raden"] = { 15, 6, 6, 763 },
			["Statticw|arugal-au"] = { 15, 5, 17, 719 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1078 },
			["Moneymay|pagle"] = { 5, 10, -22, 1078 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 663 },
			["Zuragoo|pagle"] = { 2, 11, -29, 592 },
			["Pablosanchez|raden"] = { 4, 7, -49, 1058 },
			["Proudgoyim|raden"] = { 5, 6, 112, 1187 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1221 },
			["Cvs|raden"] = { 6, 4, 105, 1357 },
			["Guanyîn|raden"] = { 6, 4, 1, 903 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 904 },
			["Regd|nazgrim"] = { 1, 9, -24, 46 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1317 },
			["Electabuzz|raden"] = { 4, 5, -34, 1061 },
			["Reckington|raden"] = { 9, 0, 22, 908 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 908 },
			["Dunkyb|raden"] = { 8, 0, 38, 1223 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 945 },
			["Marøon|raden"] = { 3, 5, 29, 1424 },
			["Arator|nazgrim"] = { 0, 7, 0, 1337 },
			["Grássburner|pagle"] = { 4, 3, 6, 1306 },
			["Sheerwill|pagle"] = { 7, 0, 19, 46 },
			["Whisper|raden"] = { 3, 4, 51, 1126 },
			["Crepes|pagle"] = { 2, 4, 3, 586 },
			["Drogon|immerseus"] = { 0, 5, -28, 198 },
			["Fingérplay|galakras"] = { 3, 2, 4, 987 },
			["Gomorrh|raden"] = { 5, 0, 81, 197 },
			["Jung|immerseus"] = { 1, 4, 9, 60 },
			["Lvl|raden"] = { 5, 0, 37, 848 },
			["Nøved|pagle"] = { 3, 2, 25, 989 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1145 },
			["Survivorzx|raden"] = { 5, 0, 56, 1404 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 198 },
			["Verdex|raden"] = { 5, 0, 41, 766 },
			["Boofed|raden"] = { 4, 0, 20, 1185 },
			["Butthuff|pagle"] = { 0, 4, -17, 803 },
			["Chotter|pagle"] = { 2, 2, 28, 1020 },
			["Tamerak|raden"] = { 3, 1, 39, 1110 },
			["Blaggie|galakras"] = { 2, 1, 7, 845 },
			["Brocodex|raden"] = { 0, 3, -21, 766 },
			["Codiplay|pagle"] = { 2, 1, 10, 663 },
			["Møonxz|raden"] = { 2, 1, 12, 1216 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 816 },
			["Icelancer|pagle"] = { 0, 2, -25, 976 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1201 },
			["Nguyen|raden"] = { 0, 2, -31, 766 },
			["Slumplord|raden"] = { 2, 0, 32, 849 },
			["Supaawar|pagle"] = { 1, 1, 21, 1236 },
			["Ashkaash|raden"] = { 0, 1, -12, 888 },
			["Farcough|galakras"] = { 0, 1, -5, 757 },
			["Huntardspec|raden"] = { 0, 1, -2, 1274 },
			["Kiluminati|pagle"] = { 0, 1, 0, 854 },
			["Savvy|immerseus"] = { 1, 0, 4, 1128 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1420 },
			["Stattic|arugal-au"] = { 0, 1, -18, 698 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 586 },
		},
	},
}

