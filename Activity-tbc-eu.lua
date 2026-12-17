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
	built = 1797533959,
	builtText = "2026-12-17 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 14, 4, 68, 86 },
			["Skullords|spineshatter"] = { 7, 6, -63, 105 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 90 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 14, 4, 68, 86 },
			["Skullords|spineshatter"] = { 7, 6, -63, 105 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 207 },
			["Swob|spineshatter"] = { 2, 0, 12, 207 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 285 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 90 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 360 },
			["Quzy|spineshatter"] = { 1, 0, 5, 352 },
			["Shifting|spineshatter"] = { 0, 1, -4, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 14, 4, 68, 86 },
			["Skullords|spineshatter"] = { 7, 6, -63, 105 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 207 },
			["Swob|spineshatter"] = { 2, 0, 12, 207 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 285 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 90 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 360 },
			["Quzy|spineshatter"] = { 1, 0, 5, 352 },
			["Shifting|spineshatter"] = { 0, 1, -4, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 11, -71, 1218 },
			["Brubru|spineshatter"] = { 10, 11, 4, 1197 },
			["Clivv|spineshatter"] = { 10, 9, 27, 1152 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 1154 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 86 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 1185 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 1203 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 1203 },
			["Skullords|spineshatter"] = { 8, 6, -53, 105 },
			["Aespo|spineshatter"] = { 7, 3, -30, 1266 },
			["Casperle|spineshatter"] = { 8, 2, 39, 1116 },
			["Koeter|spineshatter"] = { 8, 2, 21, 1130 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 1266 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 1373 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 1367 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 1367 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 1358 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 1145 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 1145 },
			["Elmiclo|spineshatter"] = { 2, 0, 12, 207 },
			["Swob|spineshatter"] = { 2, 0, 12, 207 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 285 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 1128 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 1005 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 90 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 1281 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 360 },
			["Quzy|spineshatter"] = { 1, 0, 5, 352 },
			["Shifting|spineshatter"] = { 0, 1, -4, 285 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 1274 },
		},
	},
}

