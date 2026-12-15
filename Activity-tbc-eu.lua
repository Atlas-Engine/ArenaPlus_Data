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
	built = 1797299957,
	builtText = "2026-12-14 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 9, 15, -28, 171 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 172 },
			["Vemma|spineshatter"] = { 7, 9, -18, 89 },
			["Mblol|spineshatter"] = { 6, 7, -29, 88 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 78 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 78 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 16, 16, -78, 88 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 216 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 216 },
			["Quernx|spineshatter"] = { 21, 8, 19, 226 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 225 },
			["Forksache|spineshatter"] = { 12, 14, -25, 252 },
			["Clivv|spineshatter"] = { 9, 15, -28, 171 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 191 },
			["Vemma|spineshatter"] = { 10, 12, 0, 89 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 172 },
			["Firles|spineshatter"] = { 11, 4, 17, 345 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 345 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 78 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 252 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 312 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 78 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 213 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 272 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 214 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 165 },
			["Klissang|spineshatter"] = { 3, 1, 17, 345 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 283 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 244 },
			["Udrii|spineshatter"] = { 1, 1, -12, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 88 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 216 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 216 },
			["Quernx|spineshatter"] = { 21, 8, 19, 226 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 225 },
			["Vemma|spineshatter"] = { 11, 16, -9, 89 },
			["Forksache|spineshatter"] = { 12, 14, -25, 252 },
			["Clivv|spineshatter"] = { 9, 15, -28, 171 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 191 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 78 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 78 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 172 },
			["Firles|spineshatter"] = { 11, 4, 17, 345 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 424 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 345 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 252 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 312 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 213 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 272 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 214 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 165 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 559 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 395 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 525 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 396 },
			["Klissang|spineshatter"] = { 3, 1, 17, 345 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 283 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 429 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 244 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 470 },
			["Icehell|spineshatter"] = { 2, 0, 7, 471 },
			["Udrii|spineshatter"] = { 1, 1, -12, 345 },
			["Doko|spineshatter"] = { 1, 0, 8, 451 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 525 },
			["Walida|spineshatter"] = { 1, 0, 8, 423 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 88 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 216 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 216 },
			["Quernx|spineshatter"] = { 21, 8, 19, 226 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 225 },
			["Vemma|spineshatter"] = { 11, 16, -9, 89 },
			["Forksache|spineshatter"] = { 12, 14, -25, 252 },
			["Clivv|spineshatter"] = { 9, 15, -28, 171 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 191 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 78 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 78 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 172 },
			["Firles|spineshatter"] = { 11, 4, 17, 345 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 424 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 345 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 252 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 312 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 213 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 272 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 214 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 165 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 559 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 395 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 525 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 396 },
			["Klissang|spineshatter"] = { 3, 1, 17, 345 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 283 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 429 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 244 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 470 },
			["Icehell|spineshatter"] = { 2, 0, 7, 471 },
			["Udrii|spineshatter"] = { 1, 1, -12, 345 },
			["Doko|spineshatter"] = { 1, 0, 8, 451 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 525 },
			["Walida|spineshatter"] = { 1, 0, 8, 423 },
		},
	},
}

