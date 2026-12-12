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
	built = 1797062363,
	builtText = "2026-12-12 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 429 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 423 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 442 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 442 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 464 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 406 },
			["Сократ|anniversary"] = { 11, 5, 18, 378 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 581 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 648 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 455 },
			["Skullords|spineshatter"] = { 2, 8, -63, 417 },
			["Séntti|spineshatter"] = { 4, 2, 2, 705 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 564 },
			["Oldp|spineshatter"] = { 0, 3, -31, 525 },
			["Izcall|spineshatter"] = { 0, 2, -34, 525 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 525 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 525 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 429 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 423 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 442 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 442 },
			["Skullords|spineshatter"] = { 6, 11, -97, 417 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 464 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 406 },
			["Сократ|anniversary"] = { 11, 5, 18, 378 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 581 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 648 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 455 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 840 },
			["Séntti|spineshatter"] = { 4, 2, 2, 705 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 564 },
			["Oldp|spineshatter"] = { 0, 3, -31, 525 },
			["Izcall|spineshatter"] = { 0, 2, -34, 525 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 525 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 525 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 525 },
		},
	},
}

