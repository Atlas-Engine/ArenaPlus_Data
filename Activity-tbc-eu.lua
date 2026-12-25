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
	built = 1798163956,
	builtText = "2026-12-24 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 8, 0, 24, 28 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 8, 0, 24, 28 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 164 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 8, 0, 24, 28 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 164 },
			["Quernx|spineshatter"] = { 1, 0, 12, 199 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 164 },
			["Stupidänimal|spineshatter"] = { 1, 0, 12, 198 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 8, 0, 24, 28 },
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 467 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 470 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 164 },
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 552 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 553 },
			["Quernx|spineshatter"] = { 1, 0, 12, 199 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 164 },
			["Stupidänimal|spineshatter"] = { 1, 0, 12, 198 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 8, 0, 24, 28 },
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 467 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 552 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 470 },
			["Alisanne|spineshatter"] = { 0, 1, -13, 164 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 553 },
			["Quernx|spineshatter"] = { 1, 0, 12, 199 },
			["Sheezlong|spineshatter"] = { 0, 1, -13, 164 },
			["Stupidänimal|spineshatter"] = { 1, 0, 12, 198 },
		},
	},
}

