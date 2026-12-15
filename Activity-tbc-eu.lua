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
	built = 1797314360,
	builtText = "2026-12-15 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 2, 28, 318 },
			["Sustanøn|spineshatter"] = { 7, 2, 28, 318 },
			["Mblol|spineshatter"] = { 2, 6, -33, 328 },
			["Vemma|spineshatter"] = { 2, 6, -17, 329 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 328 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 456 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 456 },
			["Quernx|spineshatter"] = { 21, 8, 19, 466 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 465 },
			["Forksache|spineshatter"] = { 12, 14, -25, 492 },
			["Clivv|spineshatter"] = { 9, 15, -28, 411 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 431 },
			["Vemma|spineshatter"] = { 10, 12, 0, 329 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 318 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 318 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 412 },
			["Firles|spineshatter"] = { 11, 4, 17, 585 },
			["Lôlgroundit|spineshatter"] = { 8, 3, 69, 664 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 585 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 492 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 552 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 453 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 512 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 454 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 405 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 635 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 636 },
			["Klissang|spineshatter"] = { 3, 1, 17, 585 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 523 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 669 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 484 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 710 },
			["Icehell|spineshatter"] = { 2, 0, 7, 711 },
			["Udrii|spineshatter"] = { 1, 1, -12, 585 },
			["Doko|spineshatter"] = { 1, 0, 8, 692 },
			["Walida|spineshatter"] = { 1, 0, 8, 663 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 328 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 456 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 456 },
			["Quernx|spineshatter"] = { 21, 8, 19, 466 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 465 },
			["Vemma|spineshatter"] = { 11, 16, -9, 329 },
			["Forksache|spineshatter"] = { 12, 14, -25, 492 },
			["Clivv|spineshatter"] = { 9, 15, -28, 411 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 431 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 318 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 318 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 412 },
			["Firles|spineshatter"] = { 11, 4, 17, 585 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 664 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 585 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 492 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 552 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 453 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 512 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 454 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 405 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 799 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 635 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 765 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 636 },
			["Klissang|spineshatter"] = { 3, 1, 17, 585 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 523 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 669 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 484 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 710 },
			["Icehell|spineshatter"] = { 2, 0, 7, 711 },
			["Udrii|spineshatter"] = { 1, 1, -12, 585 },
			["Doko|spineshatter"] = { 1, 0, 8, 692 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 765 },
			["Walida|spineshatter"] = { 1, 0, 8, 663 },
		},
	},
}

