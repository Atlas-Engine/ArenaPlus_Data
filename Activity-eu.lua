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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1798232427,
	builtText = "2026-12-25 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 25 },
			["Karnex|shekzeer"] = { 5, 0, 37, 46 },
			["Savexx|shekzeer"] = { 0, 5, -42, 46 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 25 },
			["Karnex|shekzeer"] = { 5, 0, 37, 46 },
			["Savexx|shekzeer"] = { 0, 5, -42, 46 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 46 },
			["Sofear|everlook"] = { 0, 2, -17, 87 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 25 },
			["Karnex|shekzeer"] = { 5, 0, 37, 46 },
			["Savexx|shekzeer"] = { 0, 5, -42, 46 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 46 },
			["Sofear|everlook"] = { 0, 2, -17, 87 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 650 },
			["Shoe|shekzeer"] = { 13, 18, 143, 650 },
			["Tail|razorfen"] = { 17, 13, 216, 650 },
			["Azn|shekzeer"] = { 15, 13, 193, 663 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 25 },
			["Karnex|shekzeer"] = { 5, 0, 37, 46 },
			["Savexx|shekzeer"] = { 0, 5, -42, 46 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 46 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 586 },
			["Sofear|everlook"] = { 0, 2, -17, 87 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 650 },
			["Shoe|shekzeer"] = { 13, 18, 143, 650 },
			["Tail|razorfen"] = { 18, 13, 236, 650 },
			["Azn|shekzeer"] = { 16, 13, 213, 663 },
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 1306 },
			["Srtx|shekzeer"] = { 1, 11, -34, 1366 },
			["Gavno|shekzeer"] = { 8, 0, 28, 1363 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 1364 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 25 },
			["Karnex|shekzeer"] = { 5, 0, 37, 46 },
			["Savexx|shekzeer"] = { 0, 5, -42, 46 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 1430 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 1429 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 46 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 1306 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 1126 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 586 },
			["Sofear|everlook"] = { 0, 2, -17, 87 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 1331 },
		},
	},
}

