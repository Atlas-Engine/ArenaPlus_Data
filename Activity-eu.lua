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
	built = 1798236023,
	builtText = "2026-12-25 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 85 },
			["Karnex|shekzeer"] = { 5, 0, 37, 106 },
			["Savexx|shekzeer"] = { 0, 5, -42, 106 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 106 },
			["Sofear|everlook"] = { 0, 2, -17, 147 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 85 },
			["Karnex|shekzeer"] = { 5, 0, 37, 106 },
			["Savexx|shekzeer"] = { 0, 5, -42, 106 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 106 },
			["Sofear|everlook"] = { 0, 2, -17, 147 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 710 },
			["Shoe|shekzeer"] = { 13, 18, 143, 710 },
			["Tail|razorfen"] = { 17, 13, 216, 710 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 85 },
			["Karnex|shekzeer"] = { 5, 0, 37, 106 },
			["Savexx|shekzeer"] = { 0, 5, -42, 106 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 106 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 646 },
			["Sofear|everlook"] = { 0, 2, -17, 147 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 710 },
			["Shoe|shekzeer"] = { 13, 18, 143, 710 },
			["Tail|razorfen"] = { 18, 13, 236, 710 },
			["Azn|shekzeer"] = { 16, 13, 213, 723 },
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 1366 },
			["Srtx|shekzeer"] = { 1, 11, -34, 1426 },
			["Gavno|shekzeer"] = { 8, 0, 28, 1423 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 1424 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 85 },
			["Karnex|shekzeer"] = { 5, 0, 37, 106 },
			["Savexx|shekzeer"] = { 0, 5, -42, 106 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 106 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 1366 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 1186 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 646 },
			["Sofear|everlook"] = { 0, 2, -17, 147 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 1391 },
		},
	},
}

