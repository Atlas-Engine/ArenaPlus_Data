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
	built = 1797112763,
	builtText = "2026-12-12 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 1, 6, -41, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Névermore|spineshatter"] = { 6, 4, -21, 105 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 154 },
			["Mblol|spineshatter"] = { 7, 0, 26, 176 },
			["Skullords|spineshatter"] = { 1, 6, -41, 35 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 154 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 172 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 11, 9, -29, 35 },
			["Névermore|spineshatter"] = { 6, 4, -21, 105 },
			["Mblol|spineshatter"] = { 8, 0, 32, 176 },
			["Vemma|spineshatter"] = { 8, 0, 80, 235 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 154 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 154 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 250 },
			["Dominus|spineshatter"] = { 0, 5, -41, 248 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 172 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 11, 9, -29, 35 },
			["Névermore|spineshatter"] = { 6, 4, -21, 105 },
			["Mblol|spineshatter"] = { 8, 0, 32, 176 },
			["Vemma|spineshatter"] = { 8, 0, 80, 235 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 154 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 154 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 250 },
			["Dominus|spineshatter"] = { 0, 5, -41, 248 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 172 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 19, 83, 1269 },
			["Daisyqt|spineshatter"] = { 21, 19, 83, 1263 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 1282 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 1282 },
			["Skullords|spineshatter"] = { 13, 13, -54, 35 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 1304 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 1246 },
			["Сократ|anniversary"] = { 11, 5, 18, 1218 },
			["Izabelyrg|spineshatter"] = { 9, 5, 6, 1421 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 1295 },
			["Névermore|spineshatter"] = { 6, 4, -21, 105 },
			["Mblol|spineshatter"] = { 8, 0, 32, 176 },
			["Vemma|spineshatter"] = { 8, 0, 80, 235 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 154 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 154 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 250 },
			["Dominus|spineshatter"] = { 0, 5, -41, 248 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 1404 },
			["Oldp|spineshatter"] = { 0, 3, -31, 1365 },
			["Izcall|spineshatter"] = { 0, 2, -34, 1365 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 1365 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 1365 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 1365 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 172 },
		},
	},
}

