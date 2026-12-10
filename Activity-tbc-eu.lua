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
	built = 1796932765,
	builtText = "2026-12-10 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 7, 2, 48, 28 },
			["Delivers|spineshatter"] = { 3, 6, -35, 8 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 7, 2, 48, 28 },
			["Delivers|spineshatter"] = { 3, 6, -35, 8 },
			["Kugellblitz|spineshatter"] = { 7, 2, 49, 63 },
			["Brubru|spineshatter"] = { 2, 2, -22, 87 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 48 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 7, 2, 48, 28 },
			["Delivers|spineshatter"] = { 3, 6, -35, 8 },
			["Kugellblitz|spineshatter"] = { 7, 2, 49, 63 },
			["Brubru|spineshatter"] = { 2, 2, -22, 87 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 48 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 7, 2, 48, 28 },
			["Delivers|spineshatter"] = { 3, 6, -35, 8 },
			["Kugellblitz|spineshatter"] = { 7, 2, 49, 63 },
			["Brubru|spineshatter"] = { 2, 2, -22, 87 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 48 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 565 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 30, 14, 103, 63 },
			["Carrÿ|spineshatter"] = { 22, 13, 49, 28 },
			["Forksache|spineshatter"] = { 12, 9, 42, 1337 },
			["Nennx|spineshatter"] = { 12, 9, 57, 1334 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 1224 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 1224 },
			["Skullords|spineshatter"] = { 6, 11, 7, 1286 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 1348 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 1245 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 1329 },
			["Zanven|spineshatter"] = { 10, 5, 32, 1245 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 1372 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 1369 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 1347 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 1348 },
			["Aespo|spineshatter"] = { 5, 6, -110, 1350 },
			["Delivers|spineshatter"] = { 3, 6, -35, 8 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 1363 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 1365 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 1425 },
			["Brubru|spineshatter"] = { 2, 2, -22, 87 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 1352 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 48 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 1425 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 565 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 1310 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 1245 },
		},
	},
}

