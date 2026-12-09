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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1796846367,
	builtText = "2026-12-09 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 19 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 19 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 19 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 19 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 24, 25, -97, 19 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1440 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1245 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1278 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 1357 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 1357 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1279 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1279 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 1255 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 1257 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 1289 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1348 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1418 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1418 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 1284 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1425 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1425 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 1278 },
			["Bananagram|spineshatter"] = { 5, 1, 50, 1245 },
			["Jaguár|spineshatter"] = { 5, 1, 48, 1245 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1198 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1198 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1208 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1209 },
			["Brubru|spineshatter"] = { 1, 3, -28, 1284 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1425 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1245 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1404 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1253 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 1425 },
			["Skullords|spineshatter"] = { 1, 1, -7, 1278 },
			["Ellilol|thunderstrike"] = { 1, 0, 15, 1425 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1425 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1425 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1330 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1329 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1329 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1330 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1245 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1393 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1284 },
		},
	},
}

