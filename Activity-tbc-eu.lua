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
	built = 1797515957,
	builtText = "2026-12-17 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Queueterror|spineshatter"] = { 1, 0, 5, 60 },
			["Quzy|spineshatter"] = { 1, 0, 5, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Queueterror|spineshatter"] = { 1, 0, 5, 60 },
			["Quzy|spineshatter"] = { 1, 0, 5, 52 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Queueterror|spineshatter"] = { 1, 0, 5, 60 },
			["Quzy|spineshatter"] = { 1, 0, 5, 52 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dungdang|thunderstrike"] = { 0, 1, -4, 705 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 60 },
			["Quzy|spineshatter"] = { 1, 0, 5, 52 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 918 },
			["Brubru|spineshatter"] = { 10, 12, -8, 897 },
			["Clivv|spineshatter"] = { 10, 9, 27, 852 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 853 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 885 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 903 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 903 },
			["Aespo|spineshatter"] = { 7, 3, -30, 966 },
			["Casperle|spineshatter"] = { 8, 2, 39, 816 },
			["Koeter|spineshatter"] = { 8, 2, 21, 830 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 966 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 1073 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 1067 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 1067 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 1058 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 845 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 845 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 1272 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 981 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 828 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 705 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 60 },
			["Quzy|spineshatter"] = { 1, 0, 5, 52 },
			["Skullords|spineshatter"] = { 1, 0, 10, 1065 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 974 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 1285 },
		},
	},
}

