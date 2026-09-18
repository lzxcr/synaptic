-- l3build configuration for the synaptic bundle
module = "synaptic"

sourcefiledir = "source"
sourcefiles   = {"*.dtx", "*.ins"}
docfiledir    = "build/doc"
typesetdir    = "build/typeset"
docfiles      = {"*.md"}
installfiles  = {"synaptic*.sty", "synaptic-lang-*.def"}
typesetfiles  = {
  "synaptic.dtx",
  "synaptic-tech-en.tex",
  "synaptic-tech-zh.tex",
  "synaptic-user-en.tex",
  "synaptic-user-zh.tex",
}
typesetdemofiles = {"beamer.tex", "book.tex", "journal.tex", "lecture.tex", "notes.tex"}
demofiles     = typesetdemofiles
textfiles     = {"README.md", "CHANGELOG.md", "LICENSE"}
packtdszip    = true

typesetexe    = "lualatex"
unpackexe     = "luatex"
typesetopts   = "-interaction=nonstopmode -halt-on-error"
checkengines  = {"luatex"}
stdengine     = "luatex"
checkruns     = 2

-- l3build exports PDFs to docfiledir after typesetting. Stage documentation
-- there so builds and full installations never write into the source tree.
function docinit_hook()
  local status = cleandir(docfiledir)
  if status ~= 0 then return status end

  local function stage_document(directory, file)
    if not fileexists(directory .. "/" .. file) then
      print("Missing documentation source: " .. directory .. "/" .. file)
      return 1
    end
    for _, destination in ipairs({docfiledir, typesetdir}) do
      local result = cp(file, directory, destination)
      if result ~= 0 then return result end
    end
    return 0
  end

  for _, file in ipairs(typesetfiles) do
    if file ~= "synaptic.dtx" then
      status = stage_document("docs", file)
      if status ~= 0 then return status end
    end
  end
  for _, file in ipairs(typesetdemofiles) do
    status = stage_document("examples", file)
    if status ~= 0 then return status end
  end
  status = cp("*.md", "docs", docfiledir)
  if status ~= 0 then return status end
  for _, file in ipairs(textfiles) do
    status = cp(file, ".", docfiledir)
    if status ~= 0 then return status end
  end
  return 0
end
