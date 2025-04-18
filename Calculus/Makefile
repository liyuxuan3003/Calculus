PROJECT:=Calculus

BUILD_DIR:=build

OCTAVE_DIR:=Octave
OCTAVE_BUILD_DIR:=${OCTAVE_DIR}/build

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
	Chapter09A.tex \
	Chapter09B.tex \
	Chapter09C.tex \
	Chapter09D.tex \
	Chapter09E.tex \
	Chapter10.tex \
	Chapter10A.tex \
	Chapter10B.tex \
	Chapter10C.tex \
	Chapter10D.tex \
	Chapter10E.tex \
	Chapter11.tex \
	Chapter11A.tex \
	Chapter11B.tex \
	Chapter11C.tex \
	Chapter11D.tex \
	Chapter11E.tex \
	Chapter11F.tex \
	Chapter11G.tex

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
	build/Chapter08A_Figure08.pdf \
	build/Chapter08C_Figure01.pdf \
	build/Chapter09B_Figure01.pdf \
	build/Chapter09B_Figure02.pdf \
	build/Chapter09B_Figure03.pdf \
	build/Chapter09B_Figure04.pdf \
	build/Chapter09B_Figure05.pdf \
	build/Chapter09E_Figure01.pdf \
	build/Chapter09E_Figure02.pdf \
	build/Chapter10B_Figure01.pdf \
	build/Chapter10B_Figure02.pdf \
	build/Chapter10B_Figure03.pdf \
	build/Chapter10C_Figure01.pdf \
	build/Chapter10C_Figure02.pdf \
	build/Chapter10C_Figure03.pdf \
	build/Chapter10D_Figure01.pdf \
	build/Chapter10D_Figure02.pdf \
	build/Chapter10E_Figure01.pdf \
	build/Chapter10E_Figure02.pdf \
	build/Chapter10E_Figure03.pdf \
	build/Chapter10E_Figure04.pdf \
	build/Chapter10E_Figure05.pdf \
	build/Chapter11A_Figure01.pdf \
	build/Chapter11D_Figure01.pdf \
	build/Chapter11E_Figure01.pdf \
	build/Chapter11E_Figure02.pdf \
	build/Chapter11E_Figure03.pdf

OCTS:=\
	${OCTAVE_BUILD_DIR}/Chapter09D_Octave01.pdf \
	${OCTAVE_BUILD_DIR}/Chapter09D_Octave02.pdf \
	${OCTAVE_BUILD_DIR}/Chapter09E_Octave01.pdf \
	${OCTAVE_BUILD_DIR}/Chapter09E_Octave02.pdf

default: ${BUILD_DIR} ${OCTAVE_BUILD_DIR} ${OUTPUT}
	@echo Makefile: Done!

${OUTPUT}: ${TEXS} ${FIGS} ${OCTS}
	latexmk ${FLAGS} ${PROJECT}.tex 

${BUILD_DIR}/%.pdf: %.tex
	latexmk ${FLAGS} $<

${OCTAVE_BUILD_DIR}/%.pdf: ${OCTAVE_DIR}/%.m ${OCTS_DEP}
	cd ${OCTAVE_DIR} ; octave-cli $(notdir $<)

${BUILD_DIR}:
	mkdir -p ${BUILD_DIR}

${OCTAVE_BUILD_DIR}:
	mkdir -p ${OCTAVE_BUILD_DIR}

run:default
	start ${OUTPUT}

clean:
	rm ${BUILD_DIR}/${PROJECT}.*
	rm ${BUILD_DIR}/*Figure*.*

output:
	@echo ${OUTPUT}