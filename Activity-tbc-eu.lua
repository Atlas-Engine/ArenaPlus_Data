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
	built = 1797526757,
	builtText = "2026-12-17 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Elmiclo|spineshatter"] = { 2, 0, 12, 87 },
			["Swob|spineshatter"] = { 2, 0, 12, 87 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 165 },
			["Shifting|spineshatter"] = { 0, 1, -4, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Elmiclo|spineshatter"] = { 2, 0, 12, 87 },
			["Swob|spineshatter"] = { 2, 0, 12, 87 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 165 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 240 },
			["Quzy|spineshatter"] = { 1, 0, 5, 232 },
			["Shifting|spineshatter"] = { 0, 1, -4, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Elmiclo|spineshatter"] = { 2, 0, 12, 87 },
			["Swob|spineshatter"] = { 2, 0, 12, 87 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 165 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 240 },
			["Quzy|spineshatter"] = { 1, 0, 5, 232 },
			["Shifting|spineshatter"] = { 0, 1, -4, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 1098 },
			["Brubru|spineshatter"] = { 10, 11, 4, 1077 },
			["Clivv|spineshatter"] = { 10, 9, 27, 1032 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 1033 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 1065 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 1083 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 1083 },
			["Aespo|spineshatter"] = { 7, 3, -30, 1146 },
			["Casperle|spineshatter"] = { 8, 2, 39, 996 },
			["Koeter|spineshatter"] = { 8, 2, 21, 1010 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 1146 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 1253 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 1247 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 1247 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 1238 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 1025 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 1025 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 87 },
			["Swob|spineshatter"] = { 2, 0, 12, 87 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 165 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 1008 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 885 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 1161 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 240 },
			["Quzy|spineshatter"] = { 1, 0, 5, 232 },
			["Shifting|spineshatter"] = { 0, 1, -4, 165 },
			["Skullords|spineshatter"] = { 1, 0, 10, 1245 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 1154 },
		},
	},
}

