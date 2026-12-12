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
	built = 1797105562,
	builtText = "2026-12-12 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 34 },
			["Mblol|spineshatter"] = { 7, 0, 26, 56 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 34 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 163 },
			["Mblol|spineshatter"] = { 8, 0, 32, 56 },
			["Vemma|spineshatter"] = { 8, 0, 80, 115 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 34 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 34 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 130 },
			["Dominus|spineshatter"] = { 0, 5, -41, 128 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 52 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 163 },
			["Mblol|spineshatter"] = { 8, 0, 32, 56 },
			["Vemma|spineshatter"] = { 8, 0, 80, 115 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 34 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 34 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 130 },
			["Dominus|spineshatter"] = { 0, 5, -41, 128 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 52 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 163 },
			["Mblol|spineshatter"] = { 8, 0, 32, 56 },
			["Vemma|spineshatter"] = { 8, 0, 80, 115 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 34 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 34 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 130 },
			["Dominus|spineshatter"] = { 0, 5, -41, 128 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 52 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 1149 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 1143 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 1162 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 1162 },
			["Skullords|spineshatter"] = { 12, 11, -51, 163 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 1184 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 1126 },
			["Сократ|anniversary"] = { 11, 5, 18, 1098 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 1301 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 1368 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 1175 },
			["Mblol|spineshatter"] = { 8, 0, 32, 56 },
			["Vemma|spineshatter"] = { 8, 0, 80, 115 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 34 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 34 },
			["Séntti|spineshatter"] = { 4, 2, 2, 1425 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 130 },
			["Dominus|spineshatter"] = { 0, 5, -41, 128 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 1284 },
			["Oldp|spineshatter"] = { 0, 3, -31, 1245 },
			["Izcall|spineshatter"] = { 0, 2, -34, 1245 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 1245 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 1245 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 1245 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 52 },
		},
	},
}

