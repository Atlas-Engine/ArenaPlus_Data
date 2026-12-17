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
	built = 1797512365,
	builtText = "2026-12-17 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dungdang|thunderstrike"] = { 0, 1, -4, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 858 },
			["Brubru|spineshatter"] = { 10, 12, -8, 838 },
			["Clivv|spineshatter"] = { 10, 9, 27, 792 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 794 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 825 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 843 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 843 },
			["Aespo|spineshatter"] = { 7, 3, -30, 906 },
			["Casperle|spineshatter"] = { 8, 2, 39, 756 },
			["Koeter|spineshatter"] = { 8, 2, 21, 770 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 906 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 1013 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 1007 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 1008 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 998 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 785 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 785 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 1212 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 921 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 768 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 645 },
			["Skullords|spineshatter"] = { 1, 0, 10, 1005 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 914 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 1225 },
		},
	},
}

