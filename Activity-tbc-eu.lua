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
	built = 1796698758,
	builtText = "2026-12-07 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 7, 2, -27, 158 },
			["Stupidänimal|spineshatter"] = { 7, 2, -26, 159 },
			["Clivv|spineshatter"] = { 5, 3, 29, 158 },
			["Daisyqt|spineshatter"] = { 5, 3, 29, 152 },
			["Grimroll|thunderstrike"] = { 1, 7, -34, 169 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 152 },
			["Mblol|spineshatter"] = { 3, 0, 14, 149 },
			["Brubru|spineshatter"] = { 0, 1, -11, 134 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 26, 4, 58, 159 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 169 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 182 },
			["Clivv|spineshatter"] = { 12, 9, 36, 158 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 152 },
			["Nutcracky|spineshatter"] = { 9, 12, -6, 252 },
			["Quernx|spineshatter"] = { 18, 3, -3, 158 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 254 },
			["Ellilol|thunderstrike"] = { 2, 9, -71, 308 },
			["Koeter|spineshatter"] = { 6, 4, -25, 225 },
			["Tamár|spineshatter"] = { 6, 4, -26, 225 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 279 },
			["Premier|spineshatter"] = { 4, 5, -14, 280 },
			["Tìes|spineshatter"] = { 8, 1, 76, 335 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 316 },
			["Forksache|spineshatter"] = { 5, 3, 16, 330 },
			["Nennx|spineshatter"] = { 5, 3, 23, 352 },
			["Sonickan|thunderstrike"] = { 5, 3, 35, 301 },
			["Visender|spineshatter"] = { 4, 4, 20, 318 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 259 },
			["Brubru|spineshatter"] = { 4, 1, 36, 228 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 246 },
			["Mfkaxx|spineshatter"] = { 1, 3, -6, 263 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 289 },
			["Shadøwsfall|thunderstrike"] = { 0, 2, -29, 312 },
			["Skullords|spineshatter"] = { 0, 2, -21, 225 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 262 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 152 },
			["Mblol|spineshatter"] = { 4, 0, 21, 149 },
			["Brubru|spineshatter"] = { 0, 1, -11, 134 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 159 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 308 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 169 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 312 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 252 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 182 },
			["Clivv|spineshatter"] = { 12, 9, 36, 158 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 152 },
			["Quernx|spineshatter"] = { 18, 3, -3, 158 },
			["Defaulto|spineshatter"] = { 12, 4, 14, 316 },
			["Visender|spineshatter"] = { 12, 4, 76, 318 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 254 },
			["Tìes|spineshatter"] = { 10, 3, 61, 335 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 405 },
			["Primár|spineshatter"] = { 10, 2, 85, 405 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 301 },
			["Delivers|spineshatter"] = { 6, 5, -11, 405 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 411 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 361 },
			["Koeter|spineshatter"] = { 6, 4, -25, 225 },
			["Luxani|spineshatter"] = { 8, 2, -14, 631 },
			["Tamár|spineshatter"] = { 6, 4, -26, 225 },
			["Weavex|spineshatter"] = { 8, 2, -12, 610 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 279 },
			["Premier|spineshatter"] = { 4, 5, -14, 280 },
			["Forksache|spineshatter"] = { 5, 3, 16, 330 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 536 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 538 },
			["Nennx|spineshatter"] = { 5, 3, 23, 352 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 259 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 263 },
			["Skullords|spineshatter"] = { 0, 7, -64, 225 },
			["Brubru|spineshatter"] = { 4, 1, 36, 228 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 246 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 289 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 612 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 463 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 585 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 262 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 487 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 152 },
			["Mblol|spineshatter"] = { 4, 0, 21, 149 },
			["Brubru|spineshatter"] = { 0, 1, -11, 134 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 159 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 308 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 169 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 312 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 252 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 182 },
			["Clivv|spineshatter"] = { 12, 9, 36, 158 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 152 },
			["Quernx|spineshatter"] = { 18, 3, -3, 158 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 316 },
			["Visender|spineshatter"] = { 16, 4, 112, 318 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 254 },
			["Tìes|spineshatter"] = { 10, 3, 61, 335 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 405 },
			["Primár|spineshatter"] = { 10, 2, 85, 405 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 301 },
			["Delivers|spineshatter"] = { 6, 5, -11, 405 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 411 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 361 },
			["Koeter|spineshatter"] = { 6, 4, -25, 225 },
			["Luxani|spineshatter"] = { 8, 2, -14, 631 },
			["Tamár|spineshatter"] = { 6, 4, -26, 225 },
			["Weavex|spineshatter"] = { 8, 2, -12, 610 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 279 },
			["Premier|spineshatter"] = { 4, 5, -14, 280 },
			["Forksache|spineshatter"] = { 5, 3, 16, 330 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 536 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 538 },
			["Nennx|spineshatter"] = { 5, 3, 23, 352 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 259 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 263 },
			["Skullords|spineshatter"] = { 0, 7, -64, 225 },
			["Brubru|spineshatter"] = { 4, 1, 36, 228 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 246 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 289 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 612 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 463 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 585 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 262 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 487 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 152 },
			["Mblol|spineshatter"] = { 4, 0, 21, 149 },
			["Brubru|spineshatter"] = { 0, 1, -11, 134 },
		},
	},
}

