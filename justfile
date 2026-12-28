# files
main := "index"
example := "example"

latexmkrc := ".latexmkrc"
latexindent_yaml := "latexindent.yaml"
main_sty := "tuwienassignment.sty"

# folders
out := "out"
aux := out
img := "img"
releases := "releases"

# commands
latexmk_cmd := "latexmk"
zip_cmd := "zip"
copy_cmd := "cp"
makeglossaries_cmd := "makeglossaries"
latexindent_cmd := "latexindent"

set default-list

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[default]
all: clean (fmt main) (fmt example) (build main) (build example)

build doc=main: (check-dependencies latexmk_cmd) (check-dependencies zip_cmd) (check-dependencies copy_cmd) (check-dependencies makeglossaries_cmd)
    {{ latexmk_cmd }} --shell-escape -recorder- -synctex=1 -interaction=nonstopmode -file-line-error -pdf -outdir={{ out }} -auxdir={{ aux }} {{ doc }}

fmt doc=main: (check-dependencies latexindent_cmd)
    {{ latexindent_cmd }} {{ doc }}.tex -y="defaultIndent: '  '" -l -c={{ out }}/

release version: all (copy-out main + ".pdf") (copy-out example + ".pdf")
    {{ zip_cmd }} {{ releases }}/{{ version }}.zip {{ main }}.tex {{ main_sty }} {{ latexindent_yaml }} {{ img }} {{ latexmkrc }}

[private]
copy-out file:
    {{ copy_cmd }} {{ out }}/{{ file }} {{ file }}

clean-doc doc=main:
    {{ latexmk_cmd }} -c -outdir={{ out }} -auxdir={{ aux }} {{ doc }}.tex

clean: (clean-doc main) (clean-doc example)

[private]
[windows]
check-dependencies cmd:
    @powershell -NoProfile -Command "if (-not (Get-Command {{ cmd }} -ErrorAction SilentlyContinue)) { Write-Host 'please install {{ cmd }}'; exit 1 }"

[linux]
[macos]
[private]
check-dependencies cmd:
    @command -v {{ cmd }} >/dev/null 2>&1 || { echo "please install {{ cmd }}"; exit 1; }
