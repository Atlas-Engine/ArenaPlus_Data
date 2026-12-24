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
	built = 1798124389,
	builtText = "2026-12-24 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bouddha|raden"] = { 2, 0, 14, 156 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 156 },
			["Hewters|lei-shen"] = { 0, 1, -6, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 1, 7, -70, 336 },
			["Piratepete|raden"] = { 5, 1, 95, 336 },
			["Bouddha|raden"] = { 3, 0, 18, 156 },
			["Brètt|raden"] = { 1, 1, 23, 336 },
			["Gooseus|pagle"] = { 2, 0, 25, 229 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 336 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 336 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 156 },
			["Hewters|lei-shen"] = { 0, 1, -6, 156 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 401 },
			["Virtuoso|raden"] = { 37, 10, 104, 402 },
			["Atreyuz|galakras"] = { 12, 9, 14, 516 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 516 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 608 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 607 },
			["Naïlo|galakras"] = { 7, 5, 154, 472 },
			["Dásh|nazgrim"] = { 3, 7, -23, 516 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 516 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 485 },
			["Dankorbs|pagle"] = { 4, 5, 12, 669 },
			["Fingerplay|galakras"] = { 5, 4, 31, 696 },
			["Gigawimpx|raden"] = { 4, 5, 32, 657 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 516 },
			["Nuzzles|raden"] = { 2, 7, -54, 468 },
			["Sadarade|raden"] = { 2, 7, -60, 467 },
			["Sponsorx|pagle"] = { 5, 4, -31, 678 },
			["Miposhká|lei-shen"] = { 3, 5, 52, 599 },
			["Stattic|arugal-au"] = { 1, 7, -81, 369 },
			["Twangly|pagle"] = { 3, 5, -27, 599 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 336 },
			["Butthuff|pagle"] = { 1, 6, -27, 559 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 516 },
			["Piratepete|raden"] = { 5, 1, 95, 336 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 544 },
			["Forbes|pagle"] = { 1, 4, -39, 541 },
			["Nøved|pagle"] = { 3, 2, 37, 696 },
			["Theweave|raden"] = { 4, 1, 12, 604 },
			["Xander|raden"] = { 4, 1, 15, 602 },
			["Bouddha|raden"] = { 3, 0, 18, 156 },
			["Brètt|raden"] = { 1, 1, 23, 336 },
			["Creamytotem|galakras"] = { 0, 2, 0, 614 },
			["Gooseus|pagle"] = { 2, 0, 25, 229 },
			["Hustlehard|pagle"] = { 0, 2, 0, 455 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 336 },
			["Lokopoko|pagle"] = { 0, 2, 0, 525 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 336 },
			["Reflex|raden"] = { 1, 1, 5, 682 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 156 },
			["Statticw|arugal-au"] = { 2, 0, 28, 472 },
			["Champmage|raden"] = { 1, 0, 10, 530 },
			["Hewters|lei-shen"] = { 0, 1, -6, 156 },
			["Larvá|raden"] = { 0, 1, -13, 516 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 336 },
			["Strikebike|pagle"] = { 0, 1, 0, 715 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 401 },
			["Virtuoso|raden"] = { 37, 10, 104, 402 },
			["Atreyuz|galakras"] = { 12, 9, 14, 516 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 516 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 599 },
			["Naïlo|galakras"] = { 7, 7, 154, 472 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 608 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 607 },
			["Dásh|nazgrim"] = { 3, 7, -23, 516 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 516 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 485 },
			["Dankorbs|pagle"] = { 4, 5, 12, 669 },
			["Fingerplay|galakras"] = { 5, 4, 31, 696 },
			["Gigawimpx|raden"] = { 4, 5, 32, 657 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 516 },
			["Nuzzles|raden"] = { 2, 7, -54, 468 },
			["Sadarade|raden"] = { 2, 7, -60, 467 },
			["Sponsorx|pagle"] = { 5, 4, -31, 678 },
			["Stattic|arugal-au"] = { 1, 7, -81, 369 },
			["Twangly|pagle"] = { 3, 5, -27, 599 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 336 },
			["Butthuff|pagle"] = { 1, 6, -27, 559 },
			["Totemzz|immerseus"] = { 4, 3, 61, 779 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 516 },
			["Piratepete|raden"] = { 5, 1, 95, 336 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 544 },
			["Forbes|pagle"] = { 1, 4, -39, 541 },
			["Nøved|pagle"] = { 3, 2, 37, 696 },
			["Theweave|raden"] = { 4, 1, 12, 604 },
			["Xander|raden"] = { 4, 1, 15, 602 },
			["Moneymay|pagle"] = { 2, 2, -6, 727 },
			["Xcen|raden"] = { 1, 3, 22, 723 },
			["Bbatta|pagle"] = { 0, 3, 0, 776 },
			["Bouddha|raden"] = { 3, 0, 18, 156 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 842 },
			["Killstrike|immerseus"] = { 0, 3, -15, 842 },
			["Brètt|raden"] = { 1, 1, 23, 336 },
			["Creamytotem|galakras"] = { 0, 2, 0, 614 },
			["Gooseus|pagle"] = { 2, 0, 25, 229 },
			["Hustlehard|pagle"] = { 0, 2, 0, 455 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 336 },
			["Lokopoko|pagle"] = { 0, 2, 0, 525 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 336 },
			["Reflex|raden"] = { 1, 1, 5, 682 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 156 },
			["Statticw|arugal-au"] = { 2, 0, 28, 472 },
			["Champmage|raden"] = { 1, 0, 10, 530 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 771 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 756 },
			["Drogon|immerseus"] = { 0, 1, -4, 828 },
			["Hewters|lei-shen"] = { 0, 1, -6, 156 },
			["Larvá|raden"] = { 0, 1, -13, 516 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 336 },
			["Strikebike|pagle"] = { 0, 1, 0, 715 },
		},
	},
}

