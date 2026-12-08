#!/usr/bin/env bash
# =============================================================================
# Build clean, flat-root Overleaf-ready .zip archives for every template.
# Repository: https://github.com/ruoyuguan/academic-latex-toolkit
# Copyright (c) 2026 Ruo-Yu Guan (关若禹). MIT License.
# =============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="${REPO_ROOT}/dist"

mkdir -p "${DIST_DIR}"

package_template() {
  local src_dir="$1"
  local zip_name="$2"
  local out_zip="${DIST_DIR}/${zip_name}"

  rm -f "${out_zip}"
  (
    cd "${REPO_ROOT}/${src_dir}"
    zip -r -X -q "${out_zip}" . \
      -x "*.DS_Store" \
      -x "__MACOSX/*" \
      -x ".latexmkrc" \
      -x "main.pdf" \
      -x "*.aux" \
      -x "*.bbl" \
      -x "*.blg" \
      -x "*.fdb_latexmk" \
      -x "*.fls" \
      -x "*.lof" \
      -x "*.log" \
      -x "*.lot" \
      -x "*.nav" \
      -x "*.out" \
      -x "*.run.xml" \
      -x "*.snm" \
      -x "*.synctex.gz" \
      -x "*.toc" \
      -x "*.vrb" \
      -x "*.xdv"
  )

  local size_h
  size_h="$(du -h "${out_zip}" | awk '{print $1}')"
  local count
  count="$(unzip -Z1 "${out_zip}" | grep -v '/$' | wc -l | tr -d ' ')"
  printf '  [OK] %-54s (%s, %s files)\n' "${zip_name}" "${size_h}" "${count}"
}

echo "Building Overleaf-ready template archives into dist/ ..."
package_template "poster-a0-three-column" "HUST-NGL-ISRA2026-Poster-Template-Overleaf.zip"
package_template "beamer-group-meeting"   "HUST-NGL-GroupMeeting-Beamer-Template-Overleaf.zip"
package_template "recommendation-letter"  "HUST-NGL-Recommendation-Letter-Template-Overleaf.zip"
package_template "course-paper"           "HUST-NGL-CoursePaper-Template-Overleaf.zip"
package_template "course-homework"        "HUST-NGL-Homework-Template-Overleaf.zip"
echo "Done."
