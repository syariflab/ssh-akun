#!/usr/bin/env bash
set -Eeuo pipefail

username="${USERNAME:-}"
days="${DAYS:-}"

fail() {
  printf 'ERROR: %s\n' "$1" >&2
  exit 1
}

[[ "$username" =~ ^[a-z][a-z0-9_]{2,15}$ ]] || fail "Username harus 3-16 karakter, diawali huruf kecil, dan hanya berisi huruf kecil, angka, atau underscore."
[[ "$days" =~ ^[0-9]{1,2}$ ]] || fail "Masa aktif harus berupa angka."
(( days >= 1 && days <= 90 )) || fail "Masa aktif harus antara 1 dan 90 hari."

if ! expiry="$(date -u -d "+${days} days" +'%Y-%m-%d' 2>/dev/null)"; then
  fail "Tidak dapat menghitung tanggal kedaluwarsa."
fi

summary_file="${GITHUB_STEP_SUMMARY:-}"
if [[ -n "$summary_file" ]]; then
  {
    printf '## Hasil simulasi SSH Account Generator\n\n'
    printf '| Informasi | Hasil |\n'
    printf '|---|---|\n'
    printf '| Username demo | `%s` |\n' "$username"
    printf '| Masa aktif | %s hari |\n' "$days"
    printf '| Kedaluwarsa | %s UTC |\n' "$expiry"
    printf '| Status | Validasi berhasil (simulasi) |\n\n'
    printf '> Ini hanya simulasi. Tidak ada akun Linux/SSH, password, atau layanan koneksi yang dibuat.\n'
  } >> "$summary_file"
fi

printf 'Simulasi berhasil untuk username %s. Kedaluwarsa: %s UTC.\n' "$username" "$expiry"
