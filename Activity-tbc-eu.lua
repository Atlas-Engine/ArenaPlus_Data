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
	built = 1796695157,
	builtText = "2026-12-07 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 26, 4, 58, 99 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 109 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 122 },
			["Clivv|spineshatter"] = { 12, 9, 36, 98 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 92 },
			["Quernx|spineshatter"] = { 18, 3, -3, 98 },
			["Koeter|spineshatter"] = { 6, 4, -25, 165 },
			["Tamár|spineshatter"] = { 6, 4, -26, 165 },
			["Brubru|spineshatter"] = { 4, 1, 36, 168 },
			["Skullords|spineshatter"] = { 0, 2, -21, 165 },
		},
		[2] = {
			["Mblol|spineshatter"] = { 4, 0, 21, 89 },
			["Brubru|spineshatter"] = { 0, 1, -11, 74 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 99 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 109 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 192 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 122 },
			["Clivv|spineshatter"] = { 12, 9, 36, 98 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 92 },
			["Quernx|spineshatter"] = { 18, 3, -3, 98 },
			["Ellilol|thunderstrike"] = { 8, 12, -24, 248 },
			["Shadøwsfall|thunderstrike"] = { 8, 12, -24, 252 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 194 },
			["Tìes|spineshatter"] = { 10, 3, 61, 275 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 345 },
			["Primár|spineshatter"] = { 10, 2, 85, 345 },
			["Delivers|spineshatter"] = { 6, 5, -11, 345 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 351 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 301 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 241 },
			["Koeter|spineshatter"] = { 6, 4, -25, 165 },
			["Tamár|spineshatter"] = { 6, 4, -26, 165 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 219 },
			["Premier|spineshatter"] = { 4, 5, -14, 220 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 256 },
			["Forksache|spineshatter"] = { 5, 3, 16, 270 },
			["Nennx|spineshatter"] = { 5, 3, 23, 292 },
			["Visender|spineshatter"] = { 4, 4, 20, 258 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 199 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 203 },
			["Brubru|spineshatter"] = { 4, 1, 36, 168 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 186 },
			["Skullords|spineshatter"] = { 0, 5, -52, 165 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 228 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 202 },
		},
		[2] = {
			["Mblol|spineshatter"] = { 4, 0, 21, 89 },
			["Brubru|spineshatter"] = { 0, 1, -11, 74 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 99 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 248 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 109 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 252 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 192 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 122 },
			["Clivv|spineshatter"] = { 12, 9, 36, 98 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 92 },
			["Quernx|spineshatter"] = { 18, 3, -3, 98 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 256 },
			["Visender|spineshatter"] = { 16, 4, 112, 258 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 194 },
			["Tìes|spineshatter"] = { 10, 3, 61, 275 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 345 },
			["Primár|spineshatter"] = { 10, 2, 85, 345 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 241 },
			["Delivers|spineshatter"] = { 6, 5, -11, 345 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 351 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 301 },
			["Koeter|spineshatter"] = { 6, 4, -25, 165 },
			["Luxani|spineshatter"] = { 8, 2, -14, 571 },
			["Tamár|spineshatter"] = { 6, 4, -26, 165 },
			["Weavex|spineshatter"] = { 8, 2, -12, 550 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 219 },
			["Premier|spineshatter"] = { 4, 5, -14, 220 },
			["Forksache|spineshatter"] = { 5, 3, 16, 270 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 476 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 478 },
			["Nennx|spineshatter"] = { 5, 3, 23, 292 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 199 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 203 },
			["Skullords|spineshatter"] = { 0, 7, -64, 165 },
			["Brubru|spineshatter"] = { 4, 1, 36, 168 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 186 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 228 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 552 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 403 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 525 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 202 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 427 },
		},
		[2] = {
			["Mblol|spineshatter"] = { 4, 0, 21, 89 },
			["Brubru|spineshatter"] = { 0, 1, -11, 74 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 99 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 248 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 109 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 252 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 192 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 122 },
			["Clivv|spineshatter"] = { 12, 9, 36, 98 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 92 },
			["Quernx|spineshatter"] = { 18, 3, -3, 98 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 256 },
			["Visender|spineshatter"] = { 16, 4, 112, 258 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 194 },
			["Tìes|spineshatter"] = { 10, 3, 61, 275 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 345 },
			["Primár|spineshatter"] = { 10, 2, 85, 345 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 241 },
			["Delivers|spineshatter"] = { 6, 5, -11, 345 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 351 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 301 },
			["Koeter|spineshatter"] = { 6, 4, -25, 165 },
			["Luxani|spineshatter"] = { 8, 2, -14, 571 },
			["Tamár|spineshatter"] = { 6, 4, -26, 165 },
			["Weavex|spineshatter"] = { 8, 2, -12, 550 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 219 },
			["Premier|spineshatter"] = { 4, 5, -14, 220 },
			["Forksache|spineshatter"] = { 5, 3, 16, 270 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 476 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 478 },
			["Nennx|spineshatter"] = { 5, 3, 23, 292 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 199 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 203 },
			["Skullords|spineshatter"] = { 0, 7, -64, 165 },
			["Brubru|spineshatter"] = { 4, 1, 36, 168 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 186 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 228 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 552 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 403 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 525 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 202 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 427 },
		},
		[2] = {
			["Mblol|spineshatter"] = { 4, 0, 21, 89 },
			["Brubru|spineshatter"] = { 0, 1, -11, 74 },
		},
	},
}

