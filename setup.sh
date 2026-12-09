#!/bin/dash
(
repo_dir() { ( git -C "$(dirname -- "$(realpath -- "$0" 2>/dev/null || readlink -f -- "$0" )" )" rev-parse --show-toplevel | sed 's|/$||; /^$/s|^|.|'); }
REPO_DIR="$(get_git_config_dir)"

for REL_DIR in "apt.conf.d" 
do
cd /etc/apt/"${REL_DIR}"

   for FILE in "${REPO_DIR}"/"${REL_DIR}"/*; do 
      sudo ln -sf "${REPO_DIR}"/"${REL_DIR}"/"${FILE}" "${FILE}"
   done
done
)
