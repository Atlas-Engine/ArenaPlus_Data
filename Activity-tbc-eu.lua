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
	built = 1797281959,
	builtText = "2026-12-14 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 10, 9, -49, 11 },
			["Firles|spineshatter"] = { 11, 4, 17, 45 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 45 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 12 },
			["Forksache|spineshatter"] = { 5, 4, -8, 45 },
			["Quernx|spineshatter"] = { 6, 2, -7, 45 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 45 },
			["Klissang|spineshatter"] = { 3, 1, 17, 45 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 45 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 45 },
			["Udrii|spineshatter"] = { 1, 1, -12, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 14, 12, -64, 11 },
			["Firles|spineshatter"] = { 11, 4, 17, 45 },
			["Lôlgroundit|spineshatter"] = { 8, 3, 69, 124 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 123 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 98 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 45 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 12 },
			["Forksache|spineshatter"] = { 5, 4, -8, 45 },
			["Quernx|spineshatter"] = { 6, 2, -7, 45 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 45 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 95 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 96 },
			["Klissang|spineshatter"] = { 3, 1, 17, 45 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 129 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 45 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 45 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 170 },
			["Icehell|spineshatter"] = { 2, 0, 7, 171 },
			["Udrii|spineshatter"] = { 1, 1, -12, 45 },
			["Doko|spineshatter"] = { 1, 0, 8, 152 },
			["Walida|spineshatter"] = { 1, 0, 8, 123 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 15, -87, 11 },
			["Firles|spineshatter"] = { 11, 4, 17, 45 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 124 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 123 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 98 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 45 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 12 },
			["Forksache|spineshatter"] = { 5, 4, -8, 45 },
			["Quernx|spineshatter"] = { 6, 2, -7, 45 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 45 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 259 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 95 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 225 },
			["Vemma|spineshatter"] = { 1, 4, -9, 264 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 96 },
			["Klissang|spineshatter"] = { 3, 1, 17, 45 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 129 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 45 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 45 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 170 },
			["Icehell|spineshatter"] = { 2, 0, 7, 171 },
			["Udrii|spineshatter"] = { 1, 1, -12, 45 },
			["Doko|spineshatter"] = { 1, 0, 8, 152 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 225 },
			["Walida|spineshatter"] = { 1, 0, 8, 123 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 15, -87, 11 },
			["Firles|spineshatter"] = { 11, 4, 17, 45 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 124 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 123 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 98 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 45 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 12 },
			["Forksache|spineshatter"] = { 5, 4, -8, 45 },
			["Quernx|spineshatter"] = { 6, 2, -7, 45 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 45 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 259 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 95 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 225 },
			["Vemma|spineshatter"] = { 1, 4, -9, 264 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 96 },
			["Klissang|spineshatter"] = { 3, 1, 17, 45 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 129 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 45 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 45 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 170 },
			["Icehell|spineshatter"] = { 2, 0, 7, 171 },
			["Udrii|spineshatter"] = { 1, 1, -12, 45 },
			["Doko|spineshatter"] = { 1, 0, 8, 152 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 225 },
			["Walida|spineshatter"] = { 1, 0, 8, 123 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 1175 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 1175 },
			["Orcabrina|spineshatter"] = { 25, 21, 117, 123 },
			["Sustanøn|spineshatter"] = { 25, 21, 117, 98 },
			["Clivv|spineshatter"] = { 22, 16, 33, 1212 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 1211 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 1221 },
			["Сократ|anniversary"] = { 27, 11, 117, 1208 },
			["Mblol|spineshatter"] = { 19, 18, -101, 11 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 1180 },
			["Zanven|spineshatter"] = { 11, 19, -111, 1180 },
			["Vemma|spineshatter"] = { 9, 14, -33, 264 },
			["Iogaila|spineshatter"] = { 9, 10, -5, 45 },
			["Firles|spineshatter"] = { 11, 4, 17, 45 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 124 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 1389 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 1305 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1372 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1365 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1366 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 12 },
			["Forksache|spineshatter"] = { 5, 4, -8, 45 },
			["Luxani|spineshatter"] = { 5, 4, -21, 1421 },
			["Weavex|spineshatter"] = { 5, 4, -16, 1361 },
			["Kugellblitz|spineshatter"] = { 3, 5, -36, 1385 },
			["Quernx|spineshatter"] = { 6, 2, -7, 45 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 45 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 259 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 95 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 225 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 96 },
			["Klissang|spineshatter"] = { 3, 1, 17, 45 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 129 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 45 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 45 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 170 },
			["Icehell|spineshatter"] = { 2, 0, 7, 171 },
			["Udrii|spineshatter"] = { 1, 1, -12, 45 },
			["Doko|spineshatter"] = { 1, 0, 8, 152 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 225 },
			["Walida|spineshatter"] = { 1, 0, 8, 123 },
		},
	},
}

