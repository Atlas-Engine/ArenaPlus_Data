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
	built = 1797109162,
	builtText = "2026-12-12 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Névermore|spineshatter"] = { 6, 4, -21, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Névermore|spineshatter"] = { 6, 4, -21, 45 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 94 },
			["Mblol|spineshatter"] = { 7, 0, 26, 116 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 94 },
			["Vemma|spineshatter"] = { 7, 0, 66, 175 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 112 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 223 },
			["Névermore|spineshatter"] = { 6, 4, -21, 45 },
			["Mblol|spineshatter"] = { 8, 0, 32, 116 },
			["Vemma|spineshatter"] = { 8, 0, 80, 175 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 94 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 94 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 190 },
			["Dominus|spineshatter"] = { 0, 5, -41, 188 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 112 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 223 },
			["Névermore|spineshatter"] = { 6, 4, -21, 45 },
			["Mblol|spineshatter"] = { 8, 0, 32, 116 },
			["Vemma|spineshatter"] = { 8, 0, 80, 175 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 94 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 94 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 190 },
			["Dominus|spineshatter"] = { 0, 5, -41, 188 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 112 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 19, 83, 1209 },
			["Daisyqt|spineshatter"] = { 21, 19, 83, 1203 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 1222 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 1222 },
			["Skullords|spineshatter"] = { 12, 11, -51, 223 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 1244 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 1186 },
			["Сократ|anniversary"] = { 11, 5, 18, 1158 },
			["Izabelyrg|spineshatter"] = { 9, 5, 6, 1361 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 1235 },
			["Gamerpvp|spineshatter"] = { 9, 3, 26, 1428 },
			["Névermore|spineshatter"] = { 6, 4, -21, 45 },
			["Mblol|spineshatter"] = { 8, 0, 32, 116 },
			["Vemma|spineshatter"] = { 8, 0, 80, 175 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 94 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 94 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 190 },
			["Dominus|spineshatter"] = { 0, 5, -41, 188 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 1344 },
			["Oldp|spineshatter"] = { 0, 3, -31, 1305 },
			["Izcall|spineshatter"] = { 0, 2, -34, 1305 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 1305 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 1305 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 1305 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 112 },
		},
	},
}

