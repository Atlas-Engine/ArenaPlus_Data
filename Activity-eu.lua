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
	built = 1798254029,
	builtText = "2026-12-25 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 50 },
			["Savexx|shekzeer"] = { 5, 7, -21, 50 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jaakùx|shekzeer"] = { 7, 8, 104, 97 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 50 },
			["Gavno|shekzeer"] = { 9, 5, -11, 93 },
			["ßonnießlue|shekzeer"] = { 8, 6, -12, 95 },
			["Savexx|shekzeer"] = { 5, 7, -21, 50 },
			["Sofear|everlook"] = { 5, 5, 10, 119 },
			["Talbyfirst|shekzeer"] = { 4, 4, 6, 156 },
			["Тёмаубивай|flamegor"] = { 4, 3, 59, 179 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 53 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 50 },
			["Savexx|shekzeer"] = { 13, 14, 20, 50 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 97 },
			["Gavno|shekzeer"] = { 13, 9, -35, 93 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 95 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 209 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 156 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 200 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 199 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 181 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 179 },
			["Sofear|everlook"] = { 5, 5, 10, 119 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 53 },
			["Karnex|shekzeer"] = { 0, 2, -19, 226 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 96 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 50 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 50 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 97 },
			["Gavno|shekzeer"] = { 13, 9, -35, 93 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 95 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 209 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 156 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 200 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 199 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 181 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 179 },
			["Sofear|everlook"] = { 5, 7, -7, 119 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 385 },
			["Karnex|shekzeer"] = { 5, 2, 18, 226 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 53 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 96 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 50 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 50 },
			["Dmforboost|garalon"] = { 13, 18, 143, 1010 },
			["Shoe|shekzeer"] = { 13, 18, 143, 1010 },
			["Tail|razorfen"] = { 18, 13, 236, 1010 },
			["Azn|shekzeer"] = { 16, 13, 213, 1023 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 97 },
			["Gavno|shekzeer"] = { 13, 9, -35, 93 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 95 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 209 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 156 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 200 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 199 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 181 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 179 },
			["Sofear|everlook"] = { 5, 7, -7, 119 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 385 },
			["Karnex|shekzeer"] = { 5, 2, 18, 226 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 53 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 96 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 946 },
		},
	},
}

