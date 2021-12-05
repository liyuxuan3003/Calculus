PROJECT:=Calculus

BUILD_DIR:=build

OUTPUT:=${BUILD_DIR}/${PROJECT}.pdf

FLAGS:=-xelatex -synctex=1 -interaction=nonstopmode -file-line-error -output-directory=${BUILD_DIR}

TEXS:=\
	lib/LaTeXHead.tex \
	lib/ExtensionFigure.tex \
	lib/ExtensionMathEnv.tex \
	lib/ExtensionMathSymb.tex \
	lib/ExtensionTable.tex \
	${PROJECT}.tex \
	Chapter01.tex \
	Chapter01A.tex \
	Chapter01B.tex \
	Chapter02.tex \
	Chapter02A.tex \
	Chapter02B.tex \
	Chapter03.tex \
	Chapter03A.tex \
	Chapter03B.tex \
	Chapter03C.tex \
	Chapter04.tex \
	Chapter04A.tex \
	Chapter04B.tex \
	Chapter05.tex \
	Chapter05A.tex \
	Chapter05B.tex \
	Chapter05C.tex \
	Chapter06.tex \
	Chapter06A.tex \
	Chapter06B.tex

default: ${BUILD_DIR} ${OUTPUT}
	@echo Makefile: Done!

${OUTPUT}: ${TEXS}
	latexmk ${FLAGS} ${PROJECT}.tex 

${BUILD_DIR}:
	mkdir -p ${BUILD_DIR}

run:default
	start ${OUTPUT}

clean:
	rm ${BUILD_DIR}/${PROJECT}.*

output:
	@echo ${OUTPUT}