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
	built = 1797519556,
	builtText = "2026-12-17 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 0, 1, -6, 45 },
			["Shifting|spineshatter"] = { 0, 1, -4, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 0, 1, -6, 45 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 120 },
			["Quzy|spineshatter"] = { 1, 0, 5, 112 },
			["Shifting|spineshatter"] = { 0, 1, -4, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 0, 1, -6, 45 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 120 },
			["Quzy|spineshatter"] = { 1, 0, 5, 112 },
			["Shifting|spineshatter"] = { 0, 1, -4, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 0, 1, -6, 45 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 120 },
			["Quzy|spineshatter"] = { 1, 0, 5, 112 },
			["Shifting|spineshatter"] = { 0, 1, -4, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 978 },
			["Brubru|spineshatter"] = { 10, 12, -8, 957 },
			["Clivv|spineshatter"] = { 10, 9, 27, 912 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 913 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 945 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 963 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 963 },
			["Aespo|spineshatter"] = { 7, 3, -30, 1026 },
			["Casperle|spineshatter"] = { 8, 2, 39, 876 },
			["Koeter|spineshatter"] = { 8, 2, 21, 890 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 1026 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 1133 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 1127 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 1127 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 1118 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 905 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 905 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 1332 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 1041 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 45 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 888 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 765 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 120 },
			["Quzy|spineshatter"] = { 1, 0, 5, 112 },
			["Shifting|spineshatter"] = { 0, 1, -4, 45 },
			["Skullords|spineshatter"] = { 1, 0, 10, 1125 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 1034 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 1345 },
		},
	},
}

