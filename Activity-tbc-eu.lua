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
	built = 1798073958,
	builtText = "2026-12-23 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 9, -4, 167 },
			["Daisyqt|spineshatter"] = { 8, 9, -4, 157 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 164 },
			["Quzy|spineshatter"] = { 9, 6, -54, 162 },
			["Izabelyrg|spineshatter"] = { 8, 4, 78, 104 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 77 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 104 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 211 },
			["Clivv|spineshatter"] = { 9, 9, 6, 167 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 157 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 164 },
			["Quzy|spineshatter"] = { 9, 6, -54, 162 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 182 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 181 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 301 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 196 },
			["Qusy|spineshatter"] = { 4, 6, -6, 196 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 185 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 183 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 77 },
			["Mblol|spineshatter"] = { 3, 0, 11, 354 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 104 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 211 },
			["Clivv|spineshatter"] = { 9, 9, 6, 167 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 157 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 164 },
			["Quzy|spineshatter"] = { 9, 6, -54, 162 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 182 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 181 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 301 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 196 },
			["Qusy|spineshatter"] = { 4, 6, -6, 196 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 185 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 183 },
			["Azeii|spineshatter"] = { 4, 1, -3, 464 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 464 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 464 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 77 },
			["Mblol|spineshatter"] = { 3, 0, 11, 354 },
			["Bratly|spineshatter"] = { 0, 1, -22, 644 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 17, 20, -26, 167 },
			["Daisyqt|spineshatter"] = { 17, 20, -26, 157 },
			["Mblol|spineshatter"] = { 17, 5, 80, 354 },
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 104 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 211 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1424 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 164 },
			["Quzy|spineshatter"] = { 9, 6, -54, 162 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 182 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 181 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 301 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 196 },
			["Qusy|spineshatter"] = { 4, 6, -6, 196 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 185 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 183 },
			["Azeii|spineshatter"] = { 4, 1, -3, 464 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 464 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 464 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 77 },
			["Bratly|spineshatter"] = { 0, 1, -22, 644 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 104 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 1, 1, -14, 1412 },
		},
	},
}

