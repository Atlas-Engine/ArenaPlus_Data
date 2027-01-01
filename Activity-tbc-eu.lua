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
	built = 1798822756,
	builtText = "2027-01-01 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 19 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 18 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 35 },
			["Mblol|spineshatter"] = { 3, 4, -30, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 19 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 18 },
			["Mblol|spineshatter"] = { 3, 5, -47, 35 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 35 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 162 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 130 },
			["Brubru|spineshatter"] = { 0, 1, -17, 136 },
			["Lolish|spineshatter"] = { 0, 1, -9, 147 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 106 },
			["Syztem|spineshatter"] = { 0, 1, -14, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 19 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 18 },
			["Mblol|spineshatter"] = { 3, 5, -47, 35 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 35 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 162 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 130 },
			["Brubru|spineshatter"] = { 0, 1, -17, 136 },
			["Lolish|spineshatter"] = { 0, 1, -9, 147 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 106 },
			["Syztem|spineshatter"] = { 0, 1, -14, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 19 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 18 },
			["Mblol|spineshatter"] = { 3, 5, -47, 35 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 35 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 162 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 130 },
			["Brubru|spineshatter"] = { 0, 1, -17, 136 },
			["Lolish|spineshatter"] = { 0, 1, -9, 147 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 106 },
			["Syztem|spineshatter"] = { 0, 1, -14, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 19 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 18 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 1065 },
			["Mblol|spineshatter"] = { 3, 6, -67, 35 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 35 },
			["Glf|spineshatter"] = { 2, 0, 8, 1007 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 162 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 130 },
			["Brubru|spineshatter"] = { 0, 1, -17, 136 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 989 },
			["Lolish|spineshatter"] = { 0, 1, -9, 147 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 1036 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 106 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 1146 },
			["Syztem|spineshatter"] = { 0, 1, -14, 98 },
		},
	},
}

