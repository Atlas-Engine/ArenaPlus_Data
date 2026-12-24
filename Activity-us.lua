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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798120788,
	builtText = "2026-12-24 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bouddha|raden"] = { 2, 0, 14, 96 },
			["Gooseus|pagle"] = { 2, 0, 25, 169 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 96 },
			["Hewters|lei-shen"] = { 0, 1, -6, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 8, 2, 47, 341 },
			["Virtuoso|raden"] = { 8, 2, 47, 342 },
			["Stattic|arugal-au"] = { 1, 7, -81, 309 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 276 },
			["Piratepete|raden"] = { 5, 1, 95, 276 },
			["Bouddha|raden"] = { 3, 0, 18, 96 },
			["Brètt|raden"] = { 1, 1, 23, 276 },
			["Gooseus|pagle"] = { 2, 0, 25, 169 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 276 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 276 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 96 },
			["Hewters|lei-shen"] = { 0, 1, -6, 96 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 341 },
			["Virtuoso|raden"] = { 37, 10, 104, 342 },
			["Atreyuz|galakras"] = { 12, 9, 14, 456 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 456 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 539 },
			["Naïlo|galakras"] = { 7, 7, 154, 412 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 548 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 547 },
			["Dásh|nazgrim"] = { 3, 7, -23, 456 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 456 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 425 },
			["Dankorbs|pagle"] = { 4, 5, 12, 609 },
			["Fingerplay|galakras"] = { 5, 4, 31, 636 },
			["Gigawimpx|raden"] = { 4, 5, 32, 597 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 456 },
			["Nuzzles|raden"] = { 2, 7, -54, 408 },
			["Sadarade|raden"] = { 2, 7, -60, 407 },
			["Sponsorx|pagle"] = { 5, 4, -31, 618 },
			["Stattic|arugal-au"] = { 1, 7, -81, 309 },
			["Twangly|pagle"] = { 3, 5, -27, 539 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 276 },
			["Butthuff|pagle"] = { 1, 6, -27, 499 },
			["Totemzz|immerseus"] = { 4, 3, 61, 719 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 456 },
			["Piratepete|raden"] = { 5, 1, 95, 276 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 484 },
			["Forbes|pagle"] = { 1, 4, -39, 481 },
			["Nøved|pagle"] = { 3, 2, 37, 636 },
			["Theweave|raden"] = { 4, 1, 12, 544 },
			["Xander|raden"] = { 4, 1, 15, 542 },
			["Moneymay|pagle"] = { 2, 2, -6, 667 },
			["Xcen|raden"] = { 1, 3, 22, 663 },
			["Bbatta|pagle"] = { 0, 3, 0, 716 },
			["Bouddha|raden"] = { 3, 0, 18, 96 },
			["Brètt|raden"] = { 1, 1, 23, 276 },
			["Creamytotem|galakras"] = { 0, 2, 0, 554 },
			["Gooseus|pagle"] = { 2, 0, 25, 169 },
			["Hustlehard|pagle"] = { 0, 2, 0, 395 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 276 },
			["Lokopoko|pagle"] = { 0, 2, 0, 465 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 276 },
			["Reflex|raden"] = { 1, 1, 5, 622 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 96 },
			["Statticw|arugal-au"] = { 2, 0, 28, 412 },
			["Champmage|raden"] = { 1, 0, 10, 470 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 711 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 696 },
			["Hewters|lei-shen"] = { 0, 1, -6, 96 },
			["Larvá|raden"] = { 0, 1, -13, 456 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 276 },
			["Strikebike|pagle"] = { 0, 1, 0, 655 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 341 },
			["Virtuoso|raden"] = { 37, 10, 104, 342 },
			["Atreyuz|galakras"] = { 12, 9, 14, 456 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 456 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 539 },
			["Naïlo|galakras"] = { 7, 7, 154, 412 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 548 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 547 },
			["Dásh|nazgrim"] = { 3, 7, -23, 456 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 456 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 425 },
			["Dankorbs|pagle"] = { 4, 5, 12, 609 },
			["Fingerplay|galakras"] = { 5, 4, 31, 636 },
			["Gigawimpx|raden"] = { 4, 5, 32, 597 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 456 },
			["Nuzzles|raden"] = { 2, 7, -54, 408 },
			["Sadarade|raden"] = { 2, 7, -60, 407 },
			["Sponsorx|pagle"] = { 5, 4, -31, 618 },
			["Stattic|arugal-au"] = { 1, 7, -81, 309 },
			["Twangly|pagle"] = { 3, 5, -27, 539 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 276 },
			["Butthuff|pagle"] = { 1, 6, -27, 499 },
			["Totemzz|immerseus"] = { 4, 3, 61, 719 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 456 },
			["Piratepete|raden"] = { 5, 1, 95, 276 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 484 },
			["Forbes|pagle"] = { 1, 4, -39, 481 },
			["Nøved|pagle"] = { 3, 2, 37, 636 },
			["Theweave|raden"] = { 4, 1, 12, 544 },
			["Xander|raden"] = { 4, 1, 15, 542 },
			["Moneymay|pagle"] = { 2, 2, -6, 667 },
			["Xcen|raden"] = { 1, 3, 22, 663 },
			["Bbatta|pagle"] = { 0, 3, 0, 716 },
			["Bouddha|raden"] = { 3, 0, 18, 96 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 782 },
			["Killstrike|immerseus"] = { 0, 3, -15, 782 },
			["Brètt|raden"] = { 1, 1, 23, 276 },
			["Creamytotem|galakras"] = { 0, 2, 0, 554 },
			["Gooseus|pagle"] = { 2, 0, 25, 169 },
			["Hustlehard|pagle"] = { 0, 2, 0, 395 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 276 },
			["Lokopoko|pagle"] = { 0, 2, 0, 465 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 276 },
			["Reflex|raden"] = { 1, 1, 5, 622 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 96 },
			["Statticw|arugal-au"] = { 2, 0, 28, 412 },
			["Champmage|raden"] = { 1, 0, 10, 470 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 711 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 696 },
			["Drogon|immerseus"] = { 0, 1, -4, 768 },
			["Hewters|lei-shen"] = { 0, 1, -6, 96 },
			["Larvá|raden"] = { 0, 1, -13, 456 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 276 },
			["Strikebike|pagle"] = { 0, 1, 0, 655 },
		},
	},
}

