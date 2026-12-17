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
	built = 1797469158,
	builtText = "2026-12-16 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Casperle|spineshatter"] = { 6, 1, 34, 36 },
			["Koeter|spineshatter"] = { 6, 1, 22, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 117 },
			["Clivv|spineshatter"] = { 10, 9, 27, 72 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 74 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 105 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 123 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 123 },
			["Casperle|spineshatter"] = { 8, 2, 39, 36 },
			["Koeter|spineshatter"] = { 8, 2, 21, 50 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 138 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 65 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 65 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 11, -71, 138 },
			["Brubru|spineshatter"] = { 10, 11, 4, 117 },
			["Clivv|spineshatter"] = { 10, 9, 27, 72 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 74 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 105 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 123 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 123 },
			["Aespo|spineshatter"] = { 7, 3, -30, 186 },
			["Casperle|spineshatter"] = { 8, 2, 39, 36 },
			["Koeter|spineshatter"] = { 8, 2, 21, 50 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 186 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 293 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 287 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 287 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 278 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 65 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 65 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 201 },
			["Skullords|spineshatter"] = { 1, 0, 10, 285 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 194 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 138 },
			["Brubru|spineshatter"] = { 10, 12, -8, 117 },
			["Clivv|spineshatter"] = { 10, 9, 27, 72 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 74 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 105 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 123 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 123 },
			["Aespo|spineshatter"] = { 7, 3, -30, 186 },
			["Casperle|spineshatter"] = { 8, 2, 39, 36 },
			["Koeter|spineshatter"] = { 8, 2, 21, 50 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 186 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 293 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 287 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 287 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 278 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 65 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 65 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 492 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 201 },
			["Skullords|spineshatter"] = { 1, 0, 10, 285 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 194 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 505 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 27, 19, -16, 117 },
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 138 },
			["Clivv|spineshatter"] = { 10, 9, 27, 72 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 74 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 105 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 123 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 123 },
			["Aespo|spineshatter"] = { 7, 3, -30, 186 },
			["Casperle|spineshatter"] = { 8, 2, 39, 36 },
			["Koeter|spineshatter"] = { 8, 2, 21, 50 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1365 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 186 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 293 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 287 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 287 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 278 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 65 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 65 },
			["Lôlgroundit|spineshatter"] = { 1, 2, -21, 201 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 492 },
			["Skullords|spineshatter"] = { 1, 0, 10, 285 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 194 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 505 },
		},
	},
}

