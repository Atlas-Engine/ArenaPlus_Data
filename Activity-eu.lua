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
	built = 1798261225,
	builtText = "2026-12-26 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 169 },
			["Savexx|shekzeer"] = { 5, 7, -21, 170 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 173 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 169 },
			["Savexx|shekzeer"] = { 13, 14, 20, 170 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 217 },
			["Gavno|shekzeer"] = { 13, 9, -35, 213 },
			["ßonnießlue|shekzeer"] = { 11, 9, -26, 215 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 329 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 276 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 320 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 319 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 301 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 299 },
			["Sofear|everlook"] = { 5, 5, 10, 239 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 173 },
			["Karnex|shekzeer"] = { 0, 2, -19, 346 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 170 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 169 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 217 },
			["Gavno|shekzeer"] = { 13, 9, -35, 213 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 215 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 329 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 276 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 320 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 319 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 301 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 299 },
			["Sofear|everlook"] = { 5, 7, -7, 239 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 505 },
			["Karnex|shekzeer"] = { 5, 2, 18, 346 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 173 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 216 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 170 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 169 },
			["Dmforboost|garalon"] = { 13, 18, 143, 1130 },
			["Shoe|shekzeer"] = { 13, 18, 143, 1130 },
			["Tail|razorfen"] = { 18, 13, 236, 1130 },
			["Azn|shekzeer"] = { 16, 13, 213, 1143 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 217 },
			["Gavno|shekzeer"] = { 13, 9, -35, 213 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 215 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 329 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 276 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 320 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 319 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 301 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 299 },
			["Sofear|everlook"] = { 5, 7, -7, 239 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 505 },
			["Karnex|shekzeer"] = { 5, 2, 18, 346 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 173 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 216 },
			["Schaefchen|shekzeer"] = { 2, 0, 10, 1066 },
		},
	},
}

