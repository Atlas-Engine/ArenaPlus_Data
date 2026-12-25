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
	built = 1798167624,
	builtText = "2026-12-24 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 0, 2, 0, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 0, 2, 0, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 226 },
			["Srtx|shekzeer"] = { 1, 11, -34, 286 },
			["Gavno|shekzeer"] = { 8, 0, 28, 283 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 284 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 350 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 349 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 226 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 46 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 251 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 226 },
			["Srtx|shekzeer"] = { 1, 11, -34, 286 },
			["Gavno|shekzeer"] = { 8, 0, 28, 283 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 284 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 350 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 349 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 226 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 46 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 251 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 808 },
			["Tail|razorfen"] = { 6, 8, 127, 804 },
			["Dmforboost|garalon"] = { 6, 6, 127, 808 },
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 226 },
			["Shoe|shekzeer"] = { 6, 6, 127, 808 },
			["Srtx|shekzeer"] = { 1, 11, -34, 286 },
			["Gavno|shekzeer"] = { 8, 0, 28, 283 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 284 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 350 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 349 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 226 },
			["Nightstream|hoptallus"] = { 0, 2, 0, 46 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 251 },
			["Hapless|everlook"] = { 1, 0, 4, 799 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 799 },
		},
	},
}

