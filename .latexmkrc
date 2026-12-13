# Every latexmk run in this folder (build.sh, ../notes/thesis.sh, editors, by hand) writes
# ALL output (aux, log, bbl, toc, fls, fdb_latexmk, out, pdf) to .build/, never to the repo root.
# The only PDF in the root is the deliverable NakhyeS-MTReport.pdf, copied there by build.sh.
$out_dir = '.build';
$aux_dir = '.build';
$pdf_mode = 1;
