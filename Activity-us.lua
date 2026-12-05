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
	built = 1796439611,
	builtText = "2026-12-04 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dabddaddy|raden"] = { 7, 4, 40, 39 },
			["Codiplay|pagle"] = { 8, 2, 71, 5 },
			["Bouddha|raden"] = { 4, 3, 36, 43 },
			["Wowamazingcc|raden"] = { 3, 1, 19, 5 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 13, 12, 31, 69 },
			["Codiplay|pagle"] = { 14, 4, 103, 5 },
			["Bullshööt|galakras"] = { 7, 8, -3, 92 },
			["Dabddaddy|raden"] = { 7, 4, 40, 39 },
			["Bouddha|raden"] = { 4, 3, 36, 43 },
			["Electabuzz|raden"] = { 4, 3, -11, 84 },
			["Tharealnerds|pagle"] = { 2, 5, -20, 76 },
			["Wowamazingcc|raden"] = { 4, 3, 13, 5 },
			["Çlix|pagle"] = { 2, 2, 11, 68 },
			["Drogon|immerseus"] = { 1, 3, -14, 172 },
			["Crepes|pagle"] = { 1, 2, -17, 106 },
			["Holidayhamii|pagle"] = { 1, 2, -3, 165 },
			["Euspy|raden"] = { 1, 0, 21, 88 },
			["Kenquit|pagle"] = { 1, 0, 1, 61 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 13, 12, 31, 69 },
			["Codiplay|pagle"] = { 15, 4, 111, 5 },
			["Bullshööt|galakras"] = { 7, 8, -3, 92 },
			["Dabddaddy|raden"] = { 7, 4, 40, 39 },
			["Bouddha|raden"] = { 4, 4, 27, 43 },
			["Electabuzz|raden"] = { 4, 3, -11, 84 },
			["Tharealnerds|pagle"] = { 2, 5, -20, 76 },
			["Wowamazingcc|raden"] = { 4, 3, 13, 5 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 197 },
			["Çlix|pagle"] = { 2, 2, 11, 68 },
			["Drogon|immerseus"] = { 1, 3, -14, 172 },
			["Crepes|pagle"] = { 1, 2, -17, 106 },
			["Holidayhamii|pagle"] = { 1, 2, -3, 165 },
			["Euspy|raden"] = { 1, 0, 21, 88 },
			["Kenquit|pagle"] = { 1, 0, 1, 61 },
			["Nilio|raden"] = { 0, 1, -5, 345 },
			["Pablosanchez|raden"] = { 1, 0, 10, 358 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 13, 12, 31, 69 },
			["Codiplay|pagle"] = { 15, 4, 111, 5 },
			["Sashastorm|pagle"] = { 2, 15, -14, 705 },
			["Holidayhamii|pagle"] = { 10, 6, 17, 165 },
			["Bullshööt|galakras"] = { 7, 8, -3, 92 },
			["Dabddaddy|raden"] = { 7, 4, 40, 39 },
			["Bouddha|raden"] = { 4, 5, 19, 43 },
			["Thughero|raden"] = { 8, 1, 36, 705 },
			["Electabuzz|raden"] = { 4, 3, -11, 84 },
			["Tharealnerds|pagle"] = { 2, 5, -20, 76 },
			["Wowamazingcc|raden"] = { 4, 3, 13, 5 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 197 },
			["Çlix|pagle"] = { 2, 2, 11, 68 },
			["Drogon|immerseus"] = { 1, 3, -14, 172 },
			["Crepes|pagle"] = { 1, 2, -17, 106 },
			["Euspy|raden"] = { 1, 0, 21, 88 },
			["Kenquit|pagle"] = { 1, 0, 1, 61 },
			["Nilio|raden"] = { 0, 1, -5, 345 },
			["Pablosanchez|raden"] = { 1, 0, 10, 358 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 43, 41, 16, 69 },
			["Musician|raden"] = { 20, 16, -37, 1065 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 758 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 885 },
			["Stealurgirl|raden"] = { 17, 14, -28, 1065 },
			["Holidayhamii|pagle"] = { 13, 16, -5, 165 },
			["Tharealnerds|pagle"] = { 9, 16, -54, 76 },
			["Atreyuz|galakras"] = { 12, 12, -20, 1239 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 1234 },
			["Drogon|immerseus"] = { 8, 14, -56, 172 },
			["Atiko|galakras"] = { 13, 7, 84, 1110 },
			["Codiplay|pagle"] = { 15, 4, 111, 5 },
			["Damacus|raden"] = { 12, 5, 104, 1264 },
			["Hoo|raden"] = { 7, 10, 13, 1047 },
			["Qrux|pagle"] = { 12, 5, 107, 1261 },
			["Sashastorm|pagle"] = { 2, 15, -14, 705 },
			["Guanyîn|raden"] = { 7, 9, -11, 1106 },
			["Pablosanchez|raden"] = { 11, 5, 98, 358 },
			["Bullshööt|galakras"] = { 7, 8, -3, 92 },
			["Gelonad|raden"] = { 10, 5, 175, 1252 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 1046 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1425 },
			["Trapfiendx|raden"] = { 10, 4, 66, 1324 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 885 },
			["Jujubeanz|raden"] = { 6, 7, 49, 1332 },
			["Thughero|raden"] = { 9, 4, 25, 705 },
			["Dabddaddy|raden"] = { 7, 4, 40, 39 },
			["Sponsor|raden"] = { 5, 6, -42, 1343 },
			["Stattic|arugal-au"] = { 5, 6, -19, 1074 },
			["Youcutebb|raden"] = { 5, 6, -30, 1344 },
			["Bouddha|raden"] = { 4, 5, 19, 43 },
			["Nilio|raden"] = { 2, 7, -2, 345 },
			["Pisch|arugal-au"] = { 6, 3, 36, 1071 },
			["Scarykitty|raden"] = { 7, 2, 2, 1083 },
			["Sifus|pagle"] = { 6, 3, 38, 1065 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 1368 },
			["Delvina|raden"] = { 4, 4, -24, 1245 },
			["Gogo|raden"] = { 0, 8, -72, 1118 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1425 },
			["Thebteam|pagle"] = { 7, 1, 152, 1332 },
			["Xatyka|pagle"] = { 4, 4, -22, 1245 },
			["Yuriyumi|raden"] = { 7, 1, 39, 1337 },
			["Electabuzz|raden"] = { 4, 3, -11, 84 },
			["Wowamazingcc|raden"] = { 4, 3, 13, 5 },
			["Garnaby|pagle"] = { 2, 4, 20, 1365 },
			["Heriberto|pagle"] = { 1, 5, 13, 1370 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 1259 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 197 },
			["Untaked|pagle"] = { 1, 5, -11, 1369 },
			["Jimcramer|raden"] = { 3, 2, -14, 1245 },
			["Slumpfoo|raden"] = { 3, 2, 21, 1131 },
			["Teatable|raden"] = { 5, 0, 12, 1174 },
			["Zappytits|galakras"] = { 1, 4, -9, 1380 },
			["Çlix|pagle"] = { 2, 2, 11, 68 },
			["Radendznuts|raden"] = { 2, 2, 11, 1117 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1425 },
			["Whatafear|pagle"] = { 2, 2, 27, 1311 },
			["Bigf|arugal-au"] = { 3, 0, 32, 1045 },
			["Crepes|pagle"] = { 1, 2, -17, 106 },
			["Fctry|raden"] = { 0, 3, -29, 1306 },
			["Kushgodx|raden"] = { 2, 1, 13, 1390 },
			["Rëyy|raden"] = { 0, 3, -27, 1245 },
			["Shanktits|galakras"] = { 1, 2, -3, 1368 },
			["Statticw|arugal-au"] = { 3, 0, 24, 1157 },
			["Euspy|raden"] = { 2, 0, 39, 88 },
			["Lôukî|pagle"] = { 0, 2, -9, 1425 },
			["Reflex|raden"] = { 0, 2, 0, 1163 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1425 },
			["Chotter|pagle"] = { 1, 0, 21, 1305 },
			["Daddypompum|raden"] = { 1, 0, 23, 1279 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1425 },
			["Kenquit|pagle"] = { 1, 0, 1, 61 },
			["Spongeboby|pagle"] = { 1, 0, 14, 1245 },
		},
	},
}

