-- l3build configuration for the synaptic bundle
module = "synaptic"

sourcefiledir = "."
sourcefiles   = {"synaptic.dtx", "synaptic.ins", "modules/*.dtx", "docs/*.tex", "examples/*.tex"}
docfiles      = {"docs/*.md"}
installfiles  = {"synaptic*.sty", "synaptic-lang-*.def"}
typesetfiles  = {
  "synaptic.dtx",
  "synaptic-tech-en.tex",
  "synaptic-tech-zh.tex",
  "synaptic-user-en.tex",
  "synaptic-user-zh.tex",
}
typesetdemofiles = {"beamer.tex", "book.tex", "journal.tex", "lecture.tex", "notes.tex"}
demofiles     = {"examples/*.tex"}
textfiles     = {"README.md", "CHANGELOG.md", "LICENSE"}
ctanpostdir   = "synaptic"
packtdszip    = true

typesetexe    = "lualatex"
unpackexe     = "luatex"
typesetopts   = "-interaction=nonstopmode -halt-on-error"
checkengines  = {"luatex"}
stdengine     = "luatex"
checkruns     = 2
