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
	built = 1797116360,
	builtText = "2026-12-12 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 47 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 35 },
			["Aespo|spineshatter"] = { 9, 2, -22, 59 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 47 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 35 },
			["Aespo|spineshatter"] = { 9, 2, -22, 59 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 59 },
			["Névermore|spineshatter"] = { 6, 4, -21, 165 },
			["Skullords|spineshatter"] = { 1, 6, -41, 94 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 11, 9, -29, 94 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 47 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 35 },
			["Aespo|spineshatter"] = { 9, 2, -22, 59 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 59 },
			["Névermore|spineshatter"] = { 6, 4, -21, 165 },
			["Mblol|spineshatter"] = { 8, 0, 32, 236 },
			["Vemma|spineshatter"] = { 8, 0, 80, 295 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 214 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 213 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 310 },
			["Dominus|spineshatter"] = { 0, 5, -41, 308 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 232 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 11, 9, -29, 94 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 47 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 35 },
			["Aespo|spineshatter"] = { 9, 2, -22, 59 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 59 },
			["Névermore|spineshatter"] = { 6, 4, -21, 165 },
			["Mblol|spineshatter"] = { 8, 0, 32, 236 },
			["Vemma|spineshatter"] = { 8, 0, 80, 295 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 214 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 213 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 310 },
			["Dominus|spineshatter"] = { 0, 5, -41, 308 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 232 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 19, 83, 1329 },
			["Daisyqt|spineshatter"] = { 21, 19, 83, 1323 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 1341 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 1342 },
			["Skullords|spineshatter"] = { 13, 12, -46, 94 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 1364 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 1305 },
			["Сократ|anniversary"] = { 11, 5, 18, 1278 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 47 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 1355 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 35 },
			["Aespo|spineshatter"] = { 9, 2, -22, 59 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 59 },
			["Névermore|spineshatter"] = { 6, 4, -21, 165 },
			["Mblol|spineshatter"] = { 8, 0, 32, 236 },
			["Vemma|spineshatter"] = { 8, 0, 80, 295 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 214 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 213 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 310 },
			["Dominus|spineshatter"] = { 0, 5, -41, 308 },
			["Oldp|spineshatter"] = { 0, 3, -31, 1425 },
			["Izcall|spineshatter"] = { 0, 2, -34, 1425 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 1425 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 1425 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 1425 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 232 },
		},
	},
}

