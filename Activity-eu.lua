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
	built = 1797066026,
	builtText = "2026-12-12 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Commitment|shekzeer"] = { 9, 1, 62, 613 },
			["Hapless|everlook"] = { 5, 3, 24, 681 },
			["Sírpressheal|auberdine"] = { 5, 3, 32, 681 },
			["Betix|shekzeer"] = { 0, 3, -13, 647 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 587 },
			["Thepríest|mirage-raceway"] = { 2, 1, 19, 700 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 669 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 587 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 669 },
			["Karnex|shekzeer"] = { 1, 1, 0, 587 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 652 },
			["Tenex|norushen"] = { 0, 2, -2, 648 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 587 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 587 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 686 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 687 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 767 },
			["Ягаа|flamegor"] = { 13, 13, 133, 767 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 798 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 797 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 824 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 841 },
			["Commitment|shekzeer"] = { 9, 1, 62, 613 },
			["Hapless|everlook"] = { 5, 4, 14, 681 },
			["Lemurians|garalon"] = { 2, 7, -30, 890 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 767 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 767 },
			["Seera|shekzeer"] = { 5, 4, 11, 916 },
			["Sharral|norushen"] = { 5, 4, 9, 920 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 681 },
			["Ceendare|auberdine"] = { 0, 8, -10, 950 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 700 },
			["Umbrás|auberdine"] = { 5, 3, 61, 842 },
			["Прокнула|flamegor"] = { 8, 0, 29, 947 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1023 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 767 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 734 },
			["Bachna|shekzeer"] = { 2, 3, 16, 826 },
			["Ineo|shekzeer"] = { 2, 3, -4, 861 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 962 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 883 },
			["Huanita|shekzeer"] = { 2, 2, -1, 818 },
			["Sangore|auberdine"] = { 0, 4, -11, 947 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 818 },
			["Савона|flamegor"] = { 1, 3, -21, 875 },
			["Хишнык|flamegor"] = { 2, 2, 20, 767 },
			["Ябо|flamegor"] = { 2, 2, 20, 947 },
			["Betix|shekzeer"] = { 0, 3, -13, 647 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 587 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 965 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 733 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 669 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 587 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 669 },
			["Gódx|shekzeer"] = { 1, 1, -3, 748 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 747 },
			["Karnex|shekzeer"] = { 1, 1, 0, 587 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 652 },
			["Liajin|shekzeer"] = { 1, 1, 3, 747 },
			["Mists|shekzeer"] = { 2, 0, 4, 832 },
			["Tenex|norushen"] = { 0, 2, -2, 648 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 947 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 587 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 587 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 686 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 874 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 874 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 687 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1174 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1146 },
			["Kream|shekzeer"] = { 2, 2, 192, 947 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1175 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1175 },
		},
	},
}

