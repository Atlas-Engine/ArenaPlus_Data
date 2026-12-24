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
	built = 1798081187,
	builtText = "2026-12-23 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Miposhká|lei-shen"] = { 4, 3, 50, 30 },
			["Totemzz|immerseus"] = { 4, 3, 61, 59 },
			["Bbatta|pagle"] = { 0, 3, 0, 56 },
			["Naïlo|galakras"] = { 0, 2, 0, 42 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 51 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Miposhká|lei-shen"] = { 4, 3, 50, 30 },
			["Totemzz|immerseus"] = { 4, 3, 61, 59 },
			["Bbatta|pagle"] = { 0, 3, 0, 56 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 122 },
			["Killstrike|immerseus"] = { 0, 3, -15, 122 },
			["Naïlo|galakras"] = { 0, 2, 0, 42 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 51 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 36 },
			["Drogon|immerseus"] = { 0, 1, -4, 108 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Miposhká|lei-shen"] = { 4, 3, 50, 30 },
			["Totemzz|immerseus"] = { 4, 3, 61, 59 },
			["Bbatta|pagle"] = { 0, 3, 0, 56 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 122 },
			["Killstrike|immerseus"] = { 0, 3, -15, 122 },
			["Naïlo|galakras"] = { 0, 2, 0, 42 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 51 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 36 },
			["Drogon|immerseus"] = { 0, 1, -4, 108 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Miposhká|lei-shen"] = { 4, 3, 50, 30 },
			["Totemzz|immerseus"] = { 4, 3, 61, 59 },
			["Bbatta|pagle"] = { 0, 3, 0, 56 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 122 },
			["Killstrike|immerseus"] = { 0, 3, -15, 122 },
			["Naïlo|galakras"] = { 0, 2, 0, 42 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 51 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 36 },
			["Drogon|immerseus"] = { 0, 1, -4, 108 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 1074 },
			["Virtuoso|raden"] = { 30, 32, -48, 1072 },
			["Nebuboom|nazgrim"] = { 9, 23, -26, 1063 },
			["Pisch|arugal-au"] = { 7, 10, -32, 1121 },
			["Reckology|raden"] = { 7, 10, -65, 1037 },
			["Champmage|raden"] = { 10, 6, 43, 1243 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1393 },
			["Squeezyx|raden"] = { 11, 3, 259, 1392 },
			["Statticw|arugal-au"] = { 7, 7, 55, 1074 },
			["Kazakuz|raden"] = { 8, 5, 76, 1125 },
			["Reckington|raden"] = { 13, 0, 47, 1187 },
			["ßlakee|pagle"] = { 8, 5, 167, 1124 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 1188 },
			["Angrycubanx|raden"] = { 11, 1, 246, 1088 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 959 },
			["Nuzzles|raden"] = { 6, 6, 15, 1210 },
			["Sadarade|raden"] = { 6, 6, 3, 1209 },
			["Atreyuz|galakras"] = { 8, 3, 72, 1278 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 1276 },
			["Apechamp|raden"] = { 5, 5, 1, 1340 },
			["Blankisa|raden"] = { 1, 9, -28, 1063 },
			["Daburghcuz|pagle"] = { 3, 7, -26, 122 },
			["Fctry|raden"] = { 5, 5, -18, 1340 },
			["Saintjuan|raden"] = { 7, 3, 24, 1243 },
			["Washeduptko|raden"] = { 5, 5, 17, 1339 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 1175 },
			["Piratepete|raden"] = { 7, 2, 130, 883 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1423 },
			["Suxatheals|pagle"] = { 5, 4, 22, 1063 },
			["Damacus|raden"] = { 4, 4, 4, 1244 },
			["Doorsil|galakras"] = { 0, 8, -38, 1122 },
			["Gúrú|pagle"] = { 3, 5, -17, 1345 },
			["Miposhká|lei-shen"] = { 4, 4, 50, 30 },
			["Naïlo|galakras"] = { 2, 6, 43, 42 },
			["Qrux|pagle"] = { 4, 4, 4, 1243 },
			["Trojanbubble|raden"] = { 3, 5, -24, 1346 },
			["Enhanstow|galakras"] = { 3, 4, 56, 1360 },
			["Totemzz|immerseus"] = { 4, 3, 61, 59 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1394 },
			["Fktry|raden"] = { 1, 4, -21, 1282 },
			["Slumpfoo|raden"] = { 1, 4, -25, 1281 },
			["Fingrplay|raden"] = { 3, 1, 41, 1437 },
			["Bbatta|pagle"] = { 0, 3, 0, 56 },
			["Carnilumen|pagle"] = { 0, 3, -15, 1243 },
			["Dankenstein|lei-shen"] = { 0, 3, -20, 51 },
			["Killstrike|immerseus"] = { 0, 3, -15, 122 },
			["Savvy|immerseus"] = { 0, 3, -5, 1361 },
			["Aisten|galakras"] = { 0, 2, -19, 1307 },
			["Blankis|raden"] = { 0, 2, -13, 1384 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 1063 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1436 },
			["Isabellee|raden"] = { 0, 2, -12, 1243 },
			["Laranja|raden"] = { 0, 2, -23, 1063 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1383 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 36 },
			["Drogon|immerseus"] = { 0, 1, -4, 108 },
			["Mekimeij|raden"] = { 1, 0, 8, 1309 },
			["Møonxz|raden"] = { 1, 0, 17, 1243 },
			["Mtnbrews|raden"] = { 0, 1, -6, 1094 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1429 },
		},
	},
}

