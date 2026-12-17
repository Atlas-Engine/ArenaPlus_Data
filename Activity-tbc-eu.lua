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
	built = 1797476370,
	builtText = "2026-12-16 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dungdang|thunderstrike"] = { 0, 1, -4, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Casperle|spineshatter"] = { 6, 1, 34, 156 },
			["Koeter|spineshatter"] = { 6, 1, 22, 170 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 168 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 238 },
			["Clivv|spineshatter"] = { 10, 9, 27, 192 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 194 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 226 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 243 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 243 },
			["Aespo|spineshatter"] = { 7, 3, -30, 306 },
			["Casperle|spineshatter"] = { 8, 2, 39, 156 },
			["Koeter|spineshatter"] = { 8, 2, 21, 170 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 306 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 258 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 185 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 185 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 168 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 46 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 321 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 315 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 258 },
			["Brubru|spineshatter"] = { 10, 12, -8, 238 },
			["Clivv|spineshatter"] = { 10, 9, 27, 192 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 194 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 226 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 243 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 243 },
			["Aespo|spineshatter"] = { 7, 3, -30, 306 },
			["Casperle|spineshatter"] = { 8, 2, 39, 156 },
			["Koeter|spineshatter"] = { 8, 2, 21, 170 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 306 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 413 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 407 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 408 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 398 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 185 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 185 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 612 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 321 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 168 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 46 },
			["Skullords|spineshatter"] = { 1, 0, 10, 406 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 315 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 625 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 17, 16, -33, 238 },
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 258 },
			["Clivv|spineshatter"] = { 10, 9, 27, 192 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 194 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 226 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 243 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 243 },
			["Aespo|spineshatter"] = { 7, 3, -30, 306 },
			["Casperle|spineshatter"] = { 8, 2, 39, 156 },
			["Koeter|spineshatter"] = { 8, 2, 21, 170 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 306 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 413 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 407 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 408 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 398 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 185 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 185 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 612 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 321 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 168 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 46 },
			["Skullords|spineshatter"] = { 1, 0, 10, 406 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 315 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 625 },
		},
	},
}

