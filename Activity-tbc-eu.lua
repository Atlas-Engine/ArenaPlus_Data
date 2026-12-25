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
	built = 1798228762,
	builtText = "2026-12-25 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 0, 3, -32, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 7, 5, 5, 102 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 120 },
			["Dominus|spineshatter"] = { 5, 5, 39, 116 },
			["Daisyqt|spineshatter"] = { 2, 1, 7, 164 },
			["Skullords|spineshatter"] = { 0, 3, -32, 22 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 7, 5, 5, 102 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 120 },
			["Dominus|spineshatter"] = { 5, 5, 39, 116 },
			["Daisyqt|spineshatter"] = { 2, 1, 7, 164 },
			["Skullords|spineshatter"] = { 0, 3, -32, 22 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 7, 5, 5, 102 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 120 },
			["Dominus|spineshatter"] = { 5, 5, 39, 116 },
			["Daisyqt|spineshatter"] = { 2, 1, 7, 164 },
			["Skullords|spineshatter"] = { 0, 3, -32, 22 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 7, 5, 5, 102 },
			["Dapqueue|spineshatter"] = { 5, 5, 37, 120 },
			["Dominus|spineshatter"] = { 5, 5, 39, 116 },
			["Mblol|spineshatter"] = { 8, 0, 24, 1108 },
			["Daisyqt|spineshatter"] = { 2, 1, 7, 164 },
			["Skullords|spineshatter"] = { 0, 3, -32, 22 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 1244 },
			["Quernx|spineshatter"] = { 1, 0, 12, 1279 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 1244 },
			["Stupidänimal|spineshatter"] = { 1, 0, 12, 1278 },
		},
	},
}

