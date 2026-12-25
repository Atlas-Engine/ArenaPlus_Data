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
	built = 1798239627,
	builtText = "2026-12-25 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 1, 1, -11, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 145 },
			["Karnex|shekzeer"] = { 5, 0, 37, 166 },
			["Savexx|shekzeer"] = { 0, 5, -42, 166 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 166 },
			["ßonnießlue|shekzeer"] = { 1, 1, -11, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 145 },
			["Karnex|shekzeer"] = { 5, 0, 37, 166 },
			["Savexx|shekzeer"] = { 0, 5, -42, 166 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 166 },
			["Sofear|everlook"] = { 0, 2, -17, 207 },
			["ßonnießlue|shekzeer"] = { 1, 1, -11, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 5, 2, 13, 145 },
			["Karnex|shekzeer"] = { 5, 0, 37, 166 },
			["Savexx|shekzeer"] = { 0, 5, -42, 166 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 166 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 706 },
			["Sofear|everlook"] = { 0, 2, -17, 207 },
			["ßonnießlue|shekzeer"] = { 1, 1, -11, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 770 },
			["Shoe|shekzeer"] = { 13, 18, 143, 770 },
			["Tail|razorfen"] = { 18, 13, 236, 770 },
			["Azn|shekzeer"] = { 16, 13, 213, 783 },
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 1426 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 145 },
			["Karnex|shekzeer"] = { 5, 0, 37, 166 },
			["Savexx|shekzeer"] = { 0, 5, -42, 166 },
			["Bubblebêé|everlook"] = { 0, 3, -12, 166 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 1426 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 1246 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 706 },
			["Sofear|everlook"] = { 0, 2, -17, 207 },
			["ßonnießlue|shekzeer"] = { 1, 1, -11, 51 },
		},
	},
}

