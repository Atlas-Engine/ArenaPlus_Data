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
	built = 1798250427,
	builtText = "2026-12-25 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jaakùx|shekzeer"] = { 7, 8, 104, 37 },
			["Gavno|shekzeer"] = { 9, 5, -11, 33 },
			["ßonnießlue|shekzeer"] = { 8, 6, -12, 35 },
			["Sofear|everlook"] = { 5, 5, 10, 59 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jaakùx|shekzeer"] = { 11, 12, 174, 37 },
			["Gavno|shekzeer"] = { 13, 9, -35, 33 },
			["ßonnießlue|shekzeer"] = { 11, 9, -26, 35 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 166 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 149 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 96 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 140 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 139 },
			["Savexx|shekzeer"] = { 8, 7, 41, 166 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 121 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 119 },
			["Sofear|everlook"] = { 5, 5, 10, 59 },
			["Karnex|shekzeer"] = { 0, 2, -19, 166 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jaakùx|shekzeer"] = { 11, 12, 174, 37 },
			["Gavno|shekzeer"] = { 13, 9, -35, 33 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 35 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 149 },
			["Savexx|shekzeer"] = { 8, 12, -1, 166 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 166 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 96 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 140 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 139 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 121 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 119 },
			["Sofear|everlook"] = { 5, 5, 10, 59 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 325 },
			["Karnex|shekzeer"] = { 5, 2, 18, 166 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 36 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jaakùx|shekzeer"] = { 11, 12, 174, 37 },
			["Gavno|shekzeer"] = { 13, 9, -35, 33 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 35 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 149 },
			["Savexx|shekzeer"] = { 8, 12, -1, 166 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 166 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 96 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 140 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 139 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 121 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 119 },
			["Sofear|everlook"] = { 5, 7, -7, 59 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 325 },
			["Karnex|shekzeer"] = { 5, 2, 18, 166 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 36 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 950 },
			["Shoe|shekzeer"] = { 13, 18, 143, 950 },
			["Tail|razorfen"] = { 18, 13, 236, 950 },
			["Azn|shekzeer"] = { 16, 13, 213, 963 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 37 },
			["Gavno|shekzeer"] = { 13, 9, -35, 33 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 35 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 149 },
			["Savexx|shekzeer"] = { 8, 12, -1, 166 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 166 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 96 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 140 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 139 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 121 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 119 },
			["Sofear|everlook"] = { 5, 7, -7, 59 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 325 },
			["Karnex|shekzeer"] = { 5, 2, 18, 166 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 36 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 1426 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 886 },
		},
	},
}

