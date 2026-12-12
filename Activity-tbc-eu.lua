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
	built = 1797098362,
	builtText = "2026-12-12 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 43 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 10 },
			["Dominus|spineshatter"] = { 0, 5, -41, 8 },
			["Mblol|spineshatter"] = { 1, 0, 6, 45 },
			["Vemma|spineshatter"] = { 1, 0, 14, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 43 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 10 },
			["Dominus|spineshatter"] = { 0, 5, -41, 8 },
			["Mblol|spineshatter"] = { 1, 0, 6, 45 },
			["Vemma|spineshatter"] = { 1, 0, 14, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 43 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 10 },
			["Dominus|spineshatter"] = { 0, 5, -41, 8 },
			["Mblol|spineshatter"] = { 1, 0, 6, 45 },
			["Vemma|spineshatter"] = { 1, 0, 14, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 10, 3, 12, 43 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 10 },
			["Dominus|spineshatter"] = { 0, 5, -41, 8 },
			["Mblol|spineshatter"] = { 1, 0, 6, 45 },
			["Vemma|spineshatter"] = { 1, 0, 14, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 1029 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 1023 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 1042 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 1042 },
			["Skullords|spineshatter"] = { 16, 14, -85, 43 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 1064 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 1006 },
			["Сократ|anniversary"] = { 11, 5, 18, 978 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 1181 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 1248 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 1055 },
			["Séntti|spineshatter"] = { 4, 2, 2, 1305 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 10 },
			["Dominus|spineshatter"] = { 0, 5, -41, 8 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 1164 },
			["Oldp|spineshatter"] = { 0, 3, -31, 1125 },
			["Izcall|spineshatter"] = { 0, 2, -34, 1125 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 1125 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 1125 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 1125 },
			["Mblol|spineshatter"] = { 1, 0, 6, 45 },
			["Vemma|spineshatter"] = { 1, 0, 14, 45 },
		},
	},
}

