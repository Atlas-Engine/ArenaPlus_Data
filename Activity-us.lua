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
	built = 1798127986,
	builtText = "2026-12-24 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bouddha|raden"] = { 2, 0, 14, 216 },
			["Gooseus|pagle"] = { 2, 0, 25, 289 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 216 },
			["Hewters|lei-shen"] = { 0, 1, -6, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 20, 9, 54, 461 },
			["Virtuoso|raden"] = { 20, 9, 54, 462 },
			["Atreyuz|galakras"] = { 12, 9, 14, 576 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 576 },
			["Drewwd|nazgrim"] = { 7, 5, 20, 668 },
			["Lukehunts|nazgrim"] = { 7, 5, 0, 667 },
			["Naïlo|galakras"] = { 7, 5, 154, 531 },
			["Dásh|nazgrim"] = { 3, 7, -23, 576 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 576 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 545 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 576 },
			["Nuzzles|raden"] = { 2, 7, -54, 528 },
			["Sadarade|raden"] = { 2, 7, -60, 527 },
			["Miposhká|lei-shen"] = { 3, 5, 52, 659 },
			["Stattic|arugal-au"] = { 1, 7, -81, 429 },
			["Twangly|pagle"] = { 3, 5, -27, 659 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 396 },
			["Butthuff|pagle"] = { 1, 6, -27, 619 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 576 },
			["Piratepete|raden"] = { 5, 1, 95, 396 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 604 },
			["Forbes|pagle"] = { 1, 4, -39, 601 },
			["Theweave|raden"] = { 4, 1, 12, 664 },
			["Xander|raden"] = { 4, 1, 15, 662 },
			["Bouddha|raden"] = { 3, 0, 18, 216 },
			["Gigawimpx|raden"] = { 2, 1, 22, 717 },
			["Brètt|raden"] = { 1, 1, 23, 396 },
			["Creamytotem|galakras"] = { 0, 2, 0, 673 },
			["Gooseus|pagle"] = { 2, 0, 25, 289 },
			["Hustlehard|pagle"] = { 0, 2, 0, 515 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 396 },
			["Lokopoko|pagle"] = { 0, 2, 0, 585 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 396 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 216 },
			["Statticw|arugal-au"] = { 2, 0, 28, 531 },
			["Champmage|raden"] = { 1, 0, 10, 590 },
			["Hewters|lei-shen"] = { 0, 1, -6, 216 },
			["Larvá|raden"] = { 0, 1, -13, 576 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 396 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 461 },
			["Virtuoso|raden"] = { 37, 10, 104, 462 },
			["Atreyuz|galakras"] = { 12, 9, 14, 576 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 576 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 659 },
			["Naïlo|galakras"] = { 7, 7, 154, 531 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 668 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 667 },
			["Dásh|nazgrim"] = { 3, 7, -23, 576 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 576 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 545 },
			["Dankorbs|pagle"] = { 4, 5, 12, 729 },
			["Fingerplay|galakras"] = { 5, 4, 31, 756 },
			["Gigawimpx|raden"] = { 4, 5, 32, 717 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 576 },
			["Nuzzles|raden"] = { 2, 7, -54, 528 },
			["Sadarade|raden"] = { 2, 7, -60, 527 },
			["Sponsorx|pagle"] = { 5, 4, -31, 738 },
			["Stattic|arugal-au"] = { 1, 7, -81, 429 },
			["Twangly|pagle"] = { 3, 5, -27, 659 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 396 },
			["Butthuff|pagle"] = { 1, 6, -27, 619 },
			["Totemzz|immerseus"] = { 4, 3, 61, 839 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 576 },
			["Piratepete|raden"] = { 5, 1, 95, 396 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 604 },
			["Forbes|pagle"] = { 1, 4, -39, 601 },
			["Nøved|pagle"] = { 3, 2, 37, 756 },
			["Theweave|raden"] = { 4, 1, 12, 664 },
			["Xander|raden"] = { 4, 1, 15, 662 },
			["Moneymay|pagle"] = { 2, 2, -6, 787 },
			["Xcen|raden"] = { 1, 3, 22, 783 },
			["Bbatta|pagle"] = { 0, 3, 0, 836 },
			["Bouddha|raden"] = { 3, 0, 18, 216 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 902 },
			["Killstrike|immerseus"] = { 0, 3, -15, 902 },
			["Brètt|raden"] = { 1, 1, 23, 396 },
			["Creamytotem|galakras"] = { 0, 2, 0, 673 },
			["Gooseus|pagle"] = { 2, 0, 25, 289 },
			["Hustlehard|pagle"] = { 0, 2, 0, 515 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 396 },
			["Lokopoko|pagle"] = { 0, 2, 0, 585 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 396 },
			["Reflex|raden"] = { 1, 1, 5, 742 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 216 },
			["Statticw|arugal-au"] = { 2, 0, 28, 531 },
			["Champmage|raden"] = { 1, 0, 10, 590 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 831 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 816 },
			["Drogon|immerseus"] = { 0, 1, -4, 888 },
			["Hewters|lei-shen"] = { 0, 1, -6, 216 },
			["Larvá|raden"] = { 0, 1, -13, 576 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 396 },
			["Strikebike|pagle"] = { 0, 1, 0, 775 },
		},
	},
}

