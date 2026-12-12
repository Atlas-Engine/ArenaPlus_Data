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
	built = 1797062429,
	builtText = "2026-12-12 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 9, 12, 83, 707 },
			["Ягаа|flamegor"] = { 9, 12, 83, 707 },
			["Commitment|shekzeer"] = { 9, 1, 62, 553 },
			["Hapless|everlook"] = { 5, 4, 14, 621 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 707 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 707 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 621 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 707 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 674 },
			["Thepríest|mirage-raceway"] = { 4, 2, 26, 640 },
			["Betix|shekzeer"] = { 0, 3, -13, 587 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 527 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 673 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 609 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 527 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 609 },
			["Gódx|shekzeer"] = { 1, 1, -3, 688 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 687 },
			["Karnex|shekzeer"] = { 1, 1, 0, 527 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 592 },
			["Liajin|shekzeer"] = { 1, 1, 3, 687 },
			["Tenex|norushen"] = { 0, 2, -2, 588 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 527 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 527 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 626 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 627 },
			["Хишнык|flamegor"] = { 0, 1, 0, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 707 },
			["Ягаа|flamegor"] = { 13, 13, 133, 707 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 739 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 737 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 764 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 782 },
			["Commitment|shekzeer"] = { 9, 1, 62, 553 },
			["Hapless|everlook"] = { 5, 4, 14, 621 },
			["Lemurians|garalon"] = { 2, 7, -30, 830 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 707 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 707 },
			["Seera|shekzeer"] = { 5, 4, 11, 856 },
			["Sharral|norushen"] = { 5, 4, 9, 860 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 621 },
			["Ceendare|auberdine"] = { 0, 8, -10, 890 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 640 },
			["Umbrás|auberdine"] = { 5, 3, 61, 782 },
			["Прокнула|flamegor"] = { 8, 0, 29, 887 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 963 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 707 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 674 },
			["Bachna|shekzeer"] = { 2, 3, 16, 766 },
			["Ineo|shekzeer"] = { 2, 3, -4, 801 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 902 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 823 },
			["Huanita|shekzeer"] = { 2, 2, -1, 758 },
			["Sangore|auberdine"] = { 0, 4, -11, 887 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 758 },
			["Савона|flamegor"] = { 1, 3, -21, 815 },
			["Хишнык|flamegor"] = { 2, 2, 20, 707 },
			["Ябо|flamegor"] = { 2, 2, 20, 887 },
			["Betix|shekzeer"] = { 0, 3, -13, 587 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 527 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 905 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 673 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 609 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 527 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 609 },
			["Gódx|shekzeer"] = { 1, 1, -3, 688 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 687 },
			["Karnex|shekzeer"] = { 1, 1, 0, 527 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 592 },
			["Liajin|shekzeer"] = { 1, 1, 3, 687 },
			["Mists|shekzeer"] = { 2, 0, 4, 772 },
			["Tenex|norushen"] = { 0, 2, -2, 588 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 887 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 527 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 527 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 626 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 814 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 814 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 627 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1114 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1086 },
			["Kream|shekzeer"] = { 2, 2, 192, 887 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1115 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1115 },
		},
	},
}

