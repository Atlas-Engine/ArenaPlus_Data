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
	built = 1797361188,
	builtText = "2026-12-15 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 2, 0, 277 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jimcramer|raden"] = { 13, 11, 14, 556 },
			["Musician|raden"] = { 12, 8, 19, 643 },
			["Stealurgirl|raden"] = { 12, 8, 19, 642 },
			["Bigf|arugal-au"] = { 10, 9, 112, 603 },
			["Juliuscaesar|pagle"] = { 10, 9, 190, 457 },
			["Statticw|arugal-au"] = { 7, 9, -43, 612 },
			["Nurfmedk|raden"] = { 8, 7, -6, 616 },
			["Reckology|raden"] = { 8, 7, 6, 616 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 277 },
			["Chotter|pagle"] = { 3, 3, 41, 678 },
			["Deathundeath|pagle"] = { 2, 4, 18, 694 },
			["Guanyîn|raden"] = { 1, 4, -26, 601 },
			["Radendznuts|raden"] = { 1, 4, -23, 599 },
			["Reckington|raden"] = { 5, 0, 20, 582 },
			["Skeletonzx|galakras"] = { 5, 0, 10, 457 },
			["Tortaslayer|raden"] = { 5, 0, 24, 581 },
			["Holidayhamii|pagle"] = { 1, 3, 12, 718 },
			["Rockmejalala|nazgrim"] = { 0, 3, -6, 637 },
			["Anytips|pagle"] = { 0, 2, -10, 715 },
			["Møønzx|galakras"] = { 2, 0, 4, 457 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 457 },
			["Saintarmor|pagle"] = { 0, 2, -6, 637 },
			["Slumplord|raden"] = { 0, 2, -12, 669 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 637 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 643 },
			["Stealurgirl|raden"] = { 27, 18, 24, 642 },
			["Jimcramer|raden"] = { 16, 17, -17, 556 },
			["Nurfmedk|raden"] = { 19, 14, 16, 616 },
			["Reckology|raden"] = { 19, 14, 52, 616 },
			["Bigf|arugal-au"] = { 13, 11, 165, 603 },
			["Spongethroby|pagle"] = { 9, 13, -30, 731 },
			["Drogon|immerseus"] = { 12, 9, 55, 775 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 457 },
			["Statticw|arugal-au"] = { 12, 9, 14, 612 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 773 },
			["Lukew|pagle"] = { 7, 13, -53, 739 },
			["Slumpfoo|raden"] = { 7, 13, -32, 740 },
			["Røach|raden"] = { 9, 9, 20, 732 },
			["Pablosanchez|raden"] = { 4, 10, -101, 833 },
			["Skeletonzx|galakras"] = { 14, 0, 43, 457 },
			["Saintarmor|pagle"] = { 7, 6, 16, 637 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 786 },
			["Çlix|pagle"] = { 6, 6, 38, 785 },
			["Mondozen|raden"] = { 4, 8, -24, 837 },
			["Omnixide|raden"] = { 4, 8, -9, 817 },
			["Anytips|pagle"] = { 5, 6, -12, 715 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 718 },
			["Reckington|raden"] = { 11, 0, 44, 582 },
			["Tortaslayer|raden"] = { 11, 0, 54, 581 },
			["Bamboi|pagle"] = { 6, 4, 11, 879 },
			["Sponsor|raden"] = { 8, 2, 25, 851 },
			["Verbzy|raden"] = { 6, 4, 92, 880 },
			["Youcutebb|raden"] = { 8, 2, 30, 851 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 277 },
			["Slumpbucks|raden"] = { 5, 4, 12, 761 },
			["Spongeboby|pagle"] = { 3, 6, -24, 848 },
			["Champmage|raden"] = { 4, 4, -28, 987 },
			["Nazmirr|pagle"] = { 4, 4, -8, 1212 },
			["Rockmejalala|nazgrim"] = { 3, 5, 4, 637 },
			["Drgspit|pagle"] = { 3, 4, 17, 920 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 1375 },
			["Saintjuan|raden"] = { 2, 5, -15, 817 },
			["Theweave|raden"] = { 3, 4, -36, 775 },
			["Windstorm|raden"] = { 2, 5, -44, 900 },
			["Chotter|pagle"] = { 3, 3, 41, 678 },
			["Deathundeath|pagle"] = { 2, 4, 18, 694 },
			["Defeated|raden"] = { 3, 3, -11, 817 },
			["Menotsmart|raden"] = { 3, 3, 51, 832 },
			["Guanyîn|raden"] = { 1, 4, -26, 601 },
			["Huntardspec|raden"] = { 2, 3, 14, 768 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 954 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 902 },
			["Radendznuts|raden"] = { 1, 4, -23, 599 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 840 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 780 },
			["Roach|raden"] = { 0, 4, -38, 820 },
			["Carnilumen|pagle"] = { 3, 0, 32, 817 },
			["Plum|raden"] = { 2, 1, 10, 844 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 767 },
			["Cornflakes|raden"] = { 0, 2, 0, 902 },
			["Ganggangg|immerseus"] = { 2, 0, 28, 817 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1077 },
			["Laritza|lei-shen"] = { 2, 0, 14, 997 },
			["Leddyx|pagle"] = { 2, 0, 26, 817 },
			["Magdalenia|pagle"] = { 0, 2, -23, 902 },
			["Møønzx|galakras"] = { 2, 0, 4, 457 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 457 },
			["Slumplord|raden"] = { 0, 2, -12, 669 },
			["Stattic|arugal-au"] = { 2, 0, 19, 762 },
			["Suxatheals|pagle"] = { 0, 2, -4, 997 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 637 },
			["Champlock|raden"] = { 0, 1, -10, 776 },
			["Chumpele|raden"] = { 0, 1, -11, 835 },
			["Hewters|lei-shen"] = { 1, 0, 8, 997 },
			["Hifukface|raden"] = { 1, 0, 5, 1111 },
		},
	},
}

