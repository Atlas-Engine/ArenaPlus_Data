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
	built = 1797346756,
	builtText = "2026-12-15 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 868 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 996 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 996 },
			["Quernx|spineshatter"] = { 21, 8, 19, 1006 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 1005 },
			["Vemma|spineshatter"] = { 11, 16, -9, 869 },
			["Forksache|spineshatter"] = { 12, 14, -25, 1032 },
			["Clivv|spineshatter"] = { 9, 15, -28, 951 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 971 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 858 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 858 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 952 },
			["Firles|spineshatter"] = { 11, 4, 17, 1125 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 1204 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1125 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 1032 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 1092 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 993 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 1051 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 994 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 945 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 1339 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 1175 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 1305 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 1176 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1125 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 1063 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 1209 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 1024 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 1250 },
			["Icehell|spineshatter"] = { 2, 0, 7, 1251 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1125 },
			["Doko|spineshatter"] = { 1, 0, 8, 1231 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 1305 },
			["Walida|spineshatter"] = { 1, 0, 8, 1203 },
		},
	},
}

