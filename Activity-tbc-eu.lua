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
	built = 1798826356,
	builtText = "2027-01-01 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Maviax|spineshatter"] = { 1, 0, 8, 45 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 79 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 78 },
			["Mblol|spineshatter"] = { 3, 5, -47, 95 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 95 },
			["Maviax|spineshatter"] = { 1, 0, 8, 45 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 166 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 45 },
			["Syztem|spineshatter"] = { 0, 1, -14, 158 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 79 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 78 },
			["Mblol|spineshatter"] = { 3, 5, -47, 95 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 95 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 222 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 190 },
			["Brubru|spineshatter"] = { 0, 1, -17, 196 },
			["Lolish|spineshatter"] = { 0, 1, -9, 207 },
			["Maviax|spineshatter"] = { 1, 0, 8, 45 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 166 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 45 },
			["Syztem|spineshatter"] = { 0, 1, -14, 158 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 79 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 78 },
			["Mblol|spineshatter"] = { 3, 5, -47, 95 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 95 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 222 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 190 },
			["Brubru|spineshatter"] = { 0, 1, -17, 196 },
			["Lolish|spineshatter"] = { 0, 1, -9, 207 },
			["Maviax|spineshatter"] = { 1, 0, 8, 45 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 166 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 45 },
			["Syztem|spineshatter"] = { 0, 1, -14, 158 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 79 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 78 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 1125 },
			["Mblol|spineshatter"] = { 3, 6, -67, 95 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 95 },
			["Glf|spineshatter"] = { 2, 0, 8, 1067 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 222 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 190 },
			["Brubru|spineshatter"] = { 0, 1, -17, 196 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 1049 },
			["Lolish|spineshatter"] = { 0, 1, -9, 207 },
			["Maviax|spineshatter"] = { 1, 0, 8, 45 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 1096 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 166 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 1206 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 45 },
			["Syztem|spineshatter"] = { 0, 1, -14, 158 },
		},
	},
}

