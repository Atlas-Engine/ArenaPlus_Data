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
	built = 1796702365,
	builtText = "2026-12-07 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 26, 4, 58, 219 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 229 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 242 },
			["Clivv|spineshatter"] = { 12, 9, 36, 218 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 212 },
			["Nutcracky|spineshatter"] = { 9, 12, -6, 312 },
			["Quernx|spineshatter"] = { 18, 3, -3, 218 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 314 },
			["Koeter|spineshatter"] = { 6, 4, -25, 285 },
			["Tamár|spineshatter"] = { 6, 4, -26, 285 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 339 },
			["Premier|spineshatter"] = { 4, 5, -14, 340 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 319 },
			["Brubru|spineshatter"] = { 4, 1, 36, 289 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 306 },
			["Mfkaxx|spineshatter"] = { 1, 3, -6, 323 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 349 },
			["Skullords|spineshatter"] = { 0, 2, -21, 285 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 322 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 212 },
			["Mblol|spineshatter"] = { 4, 0, 21, 209 },
			["Brubru|spineshatter"] = { 0, 1, -11, 194 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 219 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 368 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 229 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 373 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 312 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 242 },
			["Clivv|spineshatter"] = { 12, 9, 36, 218 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 212 },
			["Quernx|spineshatter"] = { 18, 3, -3, 218 },
			["Visender|spineshatter"] = { 12, 4, 76, 378 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 314 },
			["Tìes|spineshatter"] = { 10, 3, 61, 395 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 465 },
			["Primár|spineshatter"] = { 10, 2, 85, 465 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 361 },
			["Delivers|spineshatter"] = { 6, 5, -11, 465 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 471 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 421 },
			["Koeter|spineshatter"] = { 6, 4, -25, 285 },
			["Luxani|spineshatter"] = { 8, 2, -14, 691 },
			["Tamár|spineshatter"] = { 6, 4, -26, 285 },
			["Weavex|spineshatter"] = { 8, 2, -12, 670 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 339 },
			["Premier|spineshatter"] = { 4, 5, -14, 340 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 376 },
			["Forksache|spineshatter"] = { 5, 3, 16, 391 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 596 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 598 },
			["Nennx|spineshatter"] = { 5, 3, 23, 413 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 319 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 323 },
			["Skullords|spineshatter"] = { 0, 7, -64, 285 },
			["Brubru|spineshatter"] = { 4, 1, 36, 289 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 306 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 349 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 672 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 523 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 645 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 322 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 547 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 212 },
			["Mblol|spineshatter"] = { 4, 0, 21, 209 },
			["Brubru|spineshatter"] = { 0, 1, -11, 194 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 219 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 368 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 229 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 373 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 312 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 242 },
			["Clivv|spineshatter"] = { 12, 9, 36, 218 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 212 },
			["Quernx|spineshatter"] = { 18, 3, -3, 218 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 376 },
			["Visender|spineshatter"] = { 16, 4, 112, 378 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 314 },
			["Tìes|spineshatter"] = { 10, 3, 61, 395 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 465 },
			["Primár|spineshatter"] = { 10, 2, 85, 465 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 361 },
			["Delivers|spineshatter"] = { 6, 5, -11, 465 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 471 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 421 },
			["Koeter|spineshatter"] = { 6, 4, -25, 285 },
			["Luxani|spineshatter"] = { 8, 2, -14, 691 },
			["Tamár|spineshatter"] = { 6, 4, -26, 285 },
			["Weavex|spineshatter"] = { 8, 2, -12, 670 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 339 },
			["Premier|spineshatter"] = { 4, 5, -14, 340 },
			["Forksache|spineshatter"] = { 5, 3, 16, 391 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 596 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 598 },
			["Nennx|spineshatter"] = { 5, 3, 23, 413 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 319 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 323 },
			["Skullords|spineshatter"] = { 0, 7, -64, 285 },
			["Brubru|spineshatter"] = { 4, 1, 36, 289 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 306 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 349 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 672 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 523 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 645 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 322 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 547 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 212 },
			["Mblol|spineshatter"] = { 4, 0, 21, 209 },
			["Brubru|spineshatter"] = { 0, 1, -11, 194 },
		},
	},
}

