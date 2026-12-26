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
	built = 1798243225,
	builtText = "2026-12-25 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 46 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 29 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 20 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 19 },
			["Savexx|shekzeer"] = { 8, 7, 41, 46 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1 },
			["Talbyfirst|shekzeer"] = { 4, 5, -13, 46 },
			["Gavno|shekzeer"] = { 4, 4, -24, 46 },
			["Jaakùx|shekzeer"] = { 4, 4, 70, 46 },
			["Тёмаубивай|flamegor"] = { 2, 5, 20, 46 },
			["ßonnießlue|shekzeer"] = { 3, 3, -14, 46 },
			["Karnex|shekzeer"] = { 0, 2, -19, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 46 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 29 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 20 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 19 },
			["Savexx|shekzeer"] = { 8, 7, 41, 46 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1 },
			["Talbyfirst|shekzeer"] = { 4, 5, -13, 46 },
			["Gavno|shekzeer"] = { 4, 4, -24, 46 },
			["Jaakùx|shekzeer"] = { 4, 4, 70, 46 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 46 },
			["Тёмаубивай|flamegor"] = { 2, 5, 20, 46 },
			["Karnex|shekzeer"] = { 0, 2, -19, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bubblebêé|everlook"] = { 8, 12, 56, 29 },
			["Savexx|shekzeer"] = { 8, 12, -1, 46 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 46 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 20 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 19 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1 },
			["Talbyfirst|shekzeer"] = { 4, 5, -13, 46 },
			["Gavno|shekzeer"] = { 4, 4, -24, 46 },
			["Jaakùx|shekzeer"] = { 4, 4, 70, 46 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 46 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 205 },
			["Karnex|shekzeer"] = { 5, 2, 18, 46 },
			["Тёмаубивай|flamegor"] = { 2, 5, 20, 46 },
			["Sofear|everlook"] = { 0, 2, -17, 267 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bubblebêé|everlook"] = { 8, 12, 56, 29 },
			["Savexx|shekzeer"] = { 8, 12, -1, 46 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 46 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 20 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 19 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1 },
			["Talbyfirst|shekzeer"] = { 4, 5, -13, 46 },
			["Gavno|shekzeer"] = { 4, 4, -24, 46 },
			["Jaakùx|shekzeer"] = { 4, 4, 70, 46 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 46 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 205 },
			["Karnex|shekzeer"] = { 5, 2, 18, 46 },
			["Тёмаубивай|flamegor"] = { 2, 5, 20, 46 },
			["Sofear|everlook"] = { 0, 2, -17, 267 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 13, 18, 143, 830 },
			["Shoe|shekzeer"] = { 13, 18, 143, 830 },
			["Tail|razorfen"] = { 18, 13, 236, 830 },
			["Azn|shekzeer"] = { 16, 13, 213, 843 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 29 },
			["Savexx|shekzeer"] = { 8, 12, -1, 46 },
			["Biggestegoeu|shekzeer"] = { 13, 4, 27, 46 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 20 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 19 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1 },
			["Talbyfirst|shekzeer"] = { 4, 5, -13, 46 },
			["Gavno|shekzeer"] = { 4, 4, -24, 46 },
			["Jaakùx|shekzeer"] = { 4, 4, 70, 46 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 46 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 205 },
			["Karnex|shekzeer"] = { 5, 2, 18, 46 },
			["Тёмаубивай|flamegor"] = { 2, 5, 20, 46 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 1306 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 766 },
			["Sofear|everlook"] = { 0, 2, -17, 267 },
		},
	},
}

