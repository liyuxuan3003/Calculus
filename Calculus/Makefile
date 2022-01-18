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
	local/LocalCommand.tex \
	local/LocalPackage.tex \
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
	Chapter06B.tex \
	Chapter06C.tex \
	Chapter06D.tex \
	Chapter07.tex \
	Chapter07A.tex \
	Chapter07B.tex \
	Chapter07C.tex \
	Chapter07D.tex \
	Chapter08.tex \
	Chapter08A.tex \
	Chapter08B.tex \
	Chapter09.tex \
	Chapter09A.tex

FIGS:=\
	build/Chapter06C_Figure01.pdf \
	build/Chapter06C_Figure02.pdf \
	build/Chapter06C_Figure03.pdf \
	build/Chapter06C_Figure04.pdf \
	build/Chapter06C_Figure05.pdf \
	build/Chapter06C_Figure06.pdf \
	build/Chapter06C_Figure07.pdf \
	build/Chapter06C_Figure08.pdf \
	build/Chapter06C_Figure09.pdf \
	build/Chapter07A_Figure01.pdf \
	build/Chapter07A_Figure02.pdf \
	build/Chapter08A_Figure01.pdf \
	build/Chapter08A_Figure02.pdf \
	build/Chapter08A_Figure03.pdf \
	build/Chapter08A_Figure04.pdf \
	build/Chapter08A_Figure05.pdf \
	build/Chapter08A_Figure06.pdf \
	build/Chapter08A_Figure07.pdf \
	build/Chapter08A_Figure08.pdf

default: ${BUILD_DIR} ${OUTPUT}
	@echo Makefile: Done!

${OUTPUT}: ${TEXS} ${FIGS}
	latexmk ${FLAGS} ${PROJECT}.tex 

${BUILD_DIR}/%.pdf:%.tex
	latexmk ${FLAGS} $<

${BUILD_DIR}:
	mkdir -p ${BUILD_DIR}

run:default
	start ${OUTPUT}

clean:
	rm ${BUILD_DIR}/${PROJECT}.*
	rm ${BUILD_DIR}/*Figure*.*

output:
	@echo ${OUTPUT}