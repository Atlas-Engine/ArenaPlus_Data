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
	built = 1796446777,
	builtText = "2026-12-04 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilvanty|spineshatter"] = { 1, 1, -16, 166 },
			["Vanty|spineshatter"] = { 0, 2, -20, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 277 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 277 },
			["Primár|spineshatter"] = { 14, 12, -45, 331 },
			["Therín|spineshatter"] = { 14, 12, -36, 332 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 353 },
			["Clivv|spineshatter"] = { 7, 7, 19, 243 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 229 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 282 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 346 },
			["Skullords|spineshatter"] = { 4, 1, 22, 327 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 323 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 166 },
			["Vanty|spineshatter"] = { 0, 2, -20, 166 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 336 },
			["Wooders|spineshatter"] = { 1, 0, 6, 337 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 277 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 277 },
			["Brubru|spineshatter"] = { 15, 17, -90, 404 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 282 },
			["Lorsh|spineshatter"] = { 15, 17, -109, 405 },
			["Mblol|spineshatter"] = { 24, 7, -14, 498 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 486 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 485 },
			["Primár|spineshatter"] = { 14, 12, -45, 331 },
			["Therín|spineshatter"] = { 14, 12, -36, 332 },
			["Skullords|spineshatter"] = { 11, 14, -143, 327 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 353 },
			["Quernx|spineshatter"] = { 18, 4, 0, 455 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 454 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 468 },
			["Clivv|spineshatter"] = { 7, 7, 19, 243 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 229 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 463 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 360 },
			["Delivers|spineshatter"] = { 6, 4, -1, 572 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 383 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 463 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 346 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 526 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 552 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 706 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 323 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 166 },
			["Vanty|spineshatter"] = { 0, 2, -20, 166 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 336 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 526 },
			["Wooders|spineshatter"] = { 1, 0, 6, 337 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 277 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 277 },
			["Brubru|spineshatter"] = { 15, 18, -105, 404 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 405 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 282 },
			["Mblol|spineshatter"] = { 24, 8, -37, 498 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 468 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 486 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 485 },
			["Primár|spineshatter"] = { 14, 12, -45, 331 },
			["Therín|spineshatter"] = { 14, 12, -36, 332 },
			["Skullords|spineshatter"] = { 11, 14, -143, 327 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 353 },
			["Quernx|spineshatter"] = { 18, 4, 0, 455 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 454 },
			["Clivv|spineshatter"] = { 7, 7, 19, 243 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 229 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 463 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 360 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 526 },
			["Delivers|spineshatter"] = { 6, 4, -1, 572 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 383 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 463 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 346 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 552 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 706 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 323 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 166 },
			["Vanty|spineshatter"] = { 0, 2, -20, 166 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 336 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 526 },
			["Wooders|spineshatter"] = { 1, 0, 6, 337 },
		},
	},
}

