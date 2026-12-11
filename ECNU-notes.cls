%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%善用搜索功能，Ctrl+F应该不用我教，想改什么直接搜
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ECNU-notes}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% CLASS OPTIONS & BASE CLASS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newif\ifcoveringtitlepage
\DeclareOption{cover}{\coveringtitlepagetrue}
\DeclareOption{nocover}{\coveringtitlepagefalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ExecuteOptions{nocover}
\ProcessOptions\relax
\LoadClass{book}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% PAGE LAYOUT
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\usepackage{geometry}
\geometry{a4paper,top=25mm,bottom=25mm,left=18.6mm,right=18.6mm,footskip=.2in}
\setlength{\parindent}{2em}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% WATERMARK & BADGE ARTWORK
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\usepackage{draftwatermark}
\usepackage{xparse}
\SetWatermarkText{YD1}
\SetWatermarkLightness{0.975}
\SetWatermarkScale{1}
% Resolve the artwork from either the template archive or the course source tree.
\makeatletter
\edef\yd@classdir{\@currpath}
\newcommand{\ydbadgecontent}{%
  \begingroup
  \graphicspath{{\yd@classdir shared-assets/}{\yd@classdir}{shared-assets/}{../shared-assets/}{../../shared-assets/}{../../../shared-assets/}}%
  \let\input@path\Ginput@path
  \IfFileExists{badge-ecnu.pdf}
    {\includegraphics[height=10mm]{badge-ecnu.pdf}}
    {\IfFileExists{badge.pdf}
       {\includegraphics[height=10mm]{badge.pdf}}
       {\ClassWarningNoLine{ECNU-notes}{Header artwork badge-ecnu.pdf not found}%
        \rule{0pt}{10mm}}}%
  \endgroup
}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% CORE PACKAGES
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Mathematics and theorem tools
\usepackage{chngcntr}
\usepackage[all]{xy}
\usepackage{amsmath,amsfonts,amssymb,amsthm,mathtools}

% Language and document structure
\usepackage{ctex}
% Match the punctuation in the online notes when writing or pasting CJK text.
\usepackage{newunicodechar}
\newunicodechar{^^^^3002}{.}
\newunicodechar{^^^^ff0e}{.}
\newunicodechar{^^^^ff61}{.}
\newunicodechar{^^^^fe12}{.}
\newunicodechar{^^^^fe52}{.}
\usepackage{titlesec}
\usepackage{mathrsfs}
\usepackage{rotating}
\usepackage{ulem}
\usepackage{bbm}
\usepackage{dsfont}
\usepackage{enumerate}
\usepackage{enumitem}
\usepackage{imakeidx}
\usepackage{xpinyin}
\makeindex[title=名词索引,columns=3]

% Abstract environment fallback for book class
\makeatletter
\@ifundefined{abstract}{%
\providecommand{\abstractname}{Abstract}%
\newenvironment{abstract}{\small\begin{center}{\bfseries \abstractname}\end{center}\quotation}{\endquotation}%
}{}
\makeatother

% Graphics and drawing
\usepackage{graphicx}
\usepackage{pstricks}
\usepackage{xfrac}
\usepackage[makeroom]{cancel}

% Links, boxes, and utility packages
\usepackage{bookmark}
\usepackage{hyperref,theoremref}
\pdfstringdefDisableCommands{%
  \def^^^^3002{.}\def^^^^ff0e{.}\def^^^^ff61{.}\def^^^^fe12{.}\def^^^^fe52{.}%
}
\usepackage[most,many,breakable]{tcolorbox}
\usepackage{xcolor}
\usepackage{varwidth}
\usepackage{etoolbox}
\usepackage{nameref}
\usepackage{multicol,multirow,array}
\usepackage{tikz-cd}
\usepackage[ruled,vlined,linesnumbered]{algorithm2e}
\usepackage{comment}
\usepackage{import}
\usepackage{xifthen}
\usepackage{pifont}
\usepackage{pdfpages}
\usepackage{ifpdf}
\ifpdf\usepackage{transparent}\fi
\usepackage{tikzsymbols}
\usepackage{fontawesome5}
\usepackage{tikz}
\usepackage{titletoc}
\usepackage{subfigure}
\usepackage{caption}
\usepackage{quiver}
\usepackage{tikz-3dplot}
\usetikzlibrary{bending,decorations.markings,arrows.meta,calc}
\usepackage{pgfplots}
\usepgfplotslibrary{patchplots,colormaps,colorbrewer}
\pgfplotsset{compat=1.18}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TITLE & SPACING
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\titleformat{\chapter}[display]{\bfseries\Huge}{Chapter\,\thechapter}{0pt}{}
\titlespacing{\chapter}{0pt}{-10pt}{10pt}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% COLORS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Base palette (brand and neutrals)
\definecolor{brandRed}{RGB}{164,31,53}
\definecolor{brandNavy}{RGB}{2,49,102}
\definecolor{brandBlue}{RGB}{45,111,177}
\definecolor{brandSky}{RGB}{64,180,229}
\definecolor{brandPurple}{RGB}{170,123,201}
\definecolor{brandGreen}{RGB}{56,140,70}
\definecolor{brandEmerald}{RGB}{0,162,0}
\definecolor{brandAmber}{RGB}{169,121,69}
\definecolor{brandGold}{RGB}{254,216,71}
\definecolor{brandSand}{RGB}{249,241,179}
\definecolor{brandPaleGold}{RGB}{247,234,156}
\definecolor{brandTeal}{HTML}{88D6D1}
\definecolor{brandGrey}{RGB}{142,144,144}
\definecolor{brandGraphite}{RGB}{85,87,89}
\definecolor{brandBlack}{HTML}{000000}
\definecolor{brandCrimson}{HTML}{AE0000}
\definecolor{brandDarkRed}{RGB}{127,0,0}

% Semantic aliases for consistent usage
\colorlet{accentPrimary}{brandRed}
\colorlet{accentSecondary}{brandNavy}
\colorlet{accentLink}{accentPrimary}
\colorlet{accentInfo}{brandBlue}
\colorlet{accentSuccess}{brandGreen}
\colorlet{accentWarning}{brandAmber}
\colorlet{accentDanger}{brandCrimson}
\colorlet{accentMuted}{brandGrey}
\colorlet{accentNeutral}{brandGraphite}

% Environment frames/titles
\colorlet{frameTheorem}{brandPurple}

\colorlet{frameProposition}{brandSky}
\colorlet{frameExample}{brandGraphite}
\colorlet{frameDefinition}{brandRed}
\colorlet{frameNote}{brandGrey}
\colorlet{frameExercise}{accentPrimary}
\definecolor{frameCorollary}{RGB}{255,184,25}
\definecolor{frameConclusion}{RGB}{207,219,0}
\definecolor{frameLemma}{RGB}{255,99,125}
% Page accents
\colorlet{bgPrimary}{brandGold}
\colorlet{bgSecondary}{brandSand}
\colorlet{bgTertiary}{brandPaleGold}
\colorlet{textPrimary}{brandNavy}
\colorlet{textSecondary}{brandAmber}
\colorlet{textHighlight}{brandGold}
\colorlet{doc}{brandNavy}

% Backward compatibility (legacy names still work)
\colorlet{myg}{brandGreen}
\colorlet{myb}{brandBlue}
\colorlet{mytheoremfr}{frameTheorem}
\colorlet{mylemmafr}{frameLemma}
\colorlet{mypropfr}{frameProposition}
\colorlet{myexamplefr}{frameExample}
\colorlet{myexampleti}{brandBlack}
\colorlet{mydefinitfr}{frameDefinition}
\colorlet{notesgreen}{brandEmerald}
\colorlet{mypfr}{brandSky}
\colorlet{mygr}{brandGraphite}
\colorlet{myred}{brandDarkRed}
\colorlet{myyellow}{brandAmber}
\colorlet{myexercisefg}{brandTeal}
\colorlet{mynotefr}{frameNote}
\colorlet{bg@main}{bgPrimary}
\colorlet{bg@second}{bgSecondary}
\colorlet{bg@third}{bgTertiary}
\colorlet{text@main}{textHighlight}
\colorlet{text@second}{textPrimary}
\colorlet{text@third}{textSecondary}
\colorlet{myr}{accentPrimary}

% Color shortcuts
\newcommand{\textpri}[1]{\textcolor{accentPrimary}{#1}}
\newcommand{\textinfo}[1]{\textcolor{accentInfo}{#1}}
\newcommand{\textsuccess}[1]{\textcolor{accentSuccess}{#1}}
\newcommand{\textwarning}[1]{\textcolor{accentWarning}{#1}}
\newcommand{\textmuted}[1]{\textcolor{accentMuted}{#1}}
\newcommand{\hlpri}[1]{\colorbox{bgSecondary}{#1}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TCOLORBOX FOOTNOTE FIX
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\makeatletter
% Restore footnotes inside tcolorbox so numbering matches main text
\def\tcb@restore@footnote{\def\@mpfn{footnote}\def\thempfn{\arabic{footnote}}\let\@footnotetext\tcb@footnote@collect}
\long\def\tcb@footnote@collect#1{\expandafter\gappto\expandafter\tcb@footnote@acc\expandafter{\expandafter\footnotetext\expandafter[\@thefnmark]{#1}}}
\def\tcb@footnote@use{\tcb@footnote@acc\global\let\tcb@footnote@acc\@empty}
\global\let\tcb@footnote@acc\@empty
\tcbset{every box/.style={before upper pre=\tcb@restore@footnote},every box on layer 1/.append style={after app=\tcb@footnote@use}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% THEOREM-LIKE ENVIRONMENTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\tcbuselibrary{theorems,skins,hooks}
\tcbset{ydTheoremSpacing/.style={before skip=\medskipamount,after skip=\medskipamount}}
\newtcbtheorem[number within=section]{Theorem}{\underline{Theorem}}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameTheorem},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameTheorem,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameTheorem},label={th:\thetcbcounter}}{th}
\newtcbtheorem[number within=section]{Corollary}{\underline{Corollary}}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameCorollary},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameCorollary,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameCorollary},label={cor:\thetcbcounter}}{cor}
\newtcbtheorem[number within=section]{Lemma}{Lemma}{ydTheoremSpacing,enhanced,unbreakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameLemma},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameLemma,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameLemma},label={lem:\thetcbcounter}}{lem}
\newtcbtheorem[number within=section]{Prop}{\underline{Proposition}}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameProposition},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameProposition,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameProposition},label={prop:\thetcbcounter}}{prop}
\newtcbtheorem[number within=section]{Conclusion}{Conclusion}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameConclusion},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameConclusion!85!black,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameConclusion!85!black},label={con:\thetcbcounter}}{con}
\newtcbtheorem[number within=chapter]{Example}{\underline{Example}}{ydTheoremSpacing,enhanced,unbreakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameExample},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameExample,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameExample},label={eg:\thetcbcounter}}{eg}
\newtcbtheorem[number within=section]{Definition}{\underline{Definition}}{ydTheoremSpacing,enhanced,unbreakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameDefinition},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameDefinition,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameDefinition},label={def:\thetcbcounter}}{def}
\newtcbtheorem[number within=chapter]{Note}{\underline{Remark}}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameNote},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameNote,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameNote},label={nt:\thetcbcounter}}{nt}
\newtcbtheorem[number within=section]{Claim}{Claim}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameNote},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameNote,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameNote},label={nt:\thetcbcounter}}{nt}
\newtcbtheorem[number within=chapter]{Exercise}{\underline{\textbf{Exercise}}}{ydTheoremSpacing,enhanced,breakable,opacityback=0.0,frame hidden,boxrule=0sp,borderline west={2pt}{0pt}{frameExercise!85},sharp corners,detach title,before upper=\tcbtitle\par\smallskip,coltitle=frameExercise!85,fonttitle=\bfseries,description font=\mdseries,separator sign none,segmentation style={solid,frameExercise!85},label={ex:\thetcbcounter}}{ex}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SHORTCUT ENVIRONMENT WRAPPERS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ExplSyntaxOn
\tl_new:N \l__yd_index_key_tl
\int_new:N \l__yd_index_code_int
\tl_new:N \l__yd_index_py_tl

\cs_new_protected:Npn \yd_index_sortkey_set:n #1
	{
		\tl_clear:N \l__yd_index_key_tl
		\tl_map_inline:nn {#1} { \yd_index_sortkey_char:n {##1} }
		\tl_if_empty:NT \l__yd_index_key_tl
			{ \tl_set:Nx \l__yd_index_key_tl { \detokenize{#1} } }
	}

\cs_new_protected:Npn \yd_index_sortkey_char:n #1
	{
		\token_if_cs:NTF #1
			{ }
			{
				\token_if_group_begin:NTF #1
					{ }
					{
						\token_if_group_end:NTF #1
							{ }
							{
								\tl_if_blank:nTF {#1}
									{ }
									{
										\int_set:Nn \l__yd_index_code_int { \__xpinyin_char_to_unicode:n {#1} }
										\tl_if_exist:cTF { c__xpinyin_\int_use:N \l__yd_index_code_int _tl }
											{
												\tl_set:Nx \l__yd_index_py_tl
													{ \use:c { c__xpinyin_\int_use:N \l__yd_index_code_int _tl } }
												\tl_put_right:Nx \l__yd_index_key_tl
													{ \tl_lower_case:n { \tl_head:V \l__yd_index_py_tl } }
											}
											{
												\regex_match:nnTF { [A-Za-z0-9] } {#1}
													{ \tl_put_right:Nx \l__yd_index_key_tl { \tl_lower_case:n {#1} } }
													{ }
											}
									}
							}
					}
			}
	}

\cs_new_protected:Npn \yd_index_auto:n #1
	{
		\yd_index_sortkey_set:n {#1}
		\exp_args:Nx \index { \tl_use:N \l__yd_index_key_tl @ \detokenize{#1} }
	}

\cs_new_protected:Npn \yd_index_manual:nn #1#2
	{ \exp_args:Nx \index { \tl_lower_case:n {#1} @ \detokenize{#2} } }

\NewDocumentCommand{\ydindexauto}{m}{\yd_index_auto:n{#1}}
\NewDocumentCommand{\ydindexmanual}{m m}{\yd_index_manual:nn{#1}{#2}}
\ExplSyntaxOff

\NewDocumentCommand{\thm}{o m m}{%
\IfNoValueTF{#1}
{\begin{Theorem}{#2}{}#3\end{Theorem}\ifstrempty{#2}{}{\ydindexauto{#2}}}
{\begin{Theorem}{#2}{}#3\end{Theorem}\ifstrempty{#2}{}{\ydindexmanual{#1}{#2}}}%
}
\newcommand{\cor}[2]{\begin{Corollary}{#1}{}#2\end{Corollary}}
\newcommand{\mlemma}[2]{\begin{Lemma}{#1}{}#2\end{Lemma}}
\newcommand{\mprop}[2]{\begin{Prop}{#1}{}#2\end{Prop}}
\newcommand{\cl}[2]{\begin{Claim}{#1}{}#2\end{Claim}}
\newcommand{\con}[2]{\begin{Conclusion}{#1}{}#2\end{Conclusion}}
\newcommand{\clu}[2]{\con{#1}{#2}}
\newcommand{\eg}[2]{\begin{Example}{#1}{}#2\end{Example}}
\newcommand{\ex}[2]{\begin{Exercise}{#1}{}#2\end{Exercise}}
\providecommand{\qs}[2]{\ex{#1}{#2}}
\newcounter{ydsubquestion}[section]
\renewcommand{\theydsubquestion}{\alph{ydsubquestion}}
\NewDocumentCommand{\Qs}{m g}{%
\refstepcounter{ydsubquestion}%
\IfNoValueTF{#2}
{\ex{(\theydsubquestion)}{#1}}
{\ex{(\theydsubquestion)\ #1}{#2}}%
}
\NewDocumentCommand{\dfn}{o m m}{%
\IfNoValueTF{#1}
{\begin{Definition}{#2}{}#3\end{Definition}\ifstrempty{#2}{}{\ydindexauto{#2}}}
{\begin{Definition}{#2}{}#3\end{Definition}\ifstrempty{#2}{}{\ydindexmanual{#1}{#2}}}%
}
\newcommand{\sol}{{\setlength{\parindent}{0cm}\textbf{\textit{Sol:}}\setlength{\parindent}{1cm}}}
\newcommand{\pf}[2]{\begin{myproof}[#1]#2\end{myproof}}
\newcommand{\nt}[2]{\begin{Note}{#1}{}#2\end{Note}}
\newcommand*\circled[1]{\tikz[baseline=(char.base)]{\node[shape=circle,draw,inner sep=1pt](char){#1};}}
\newcommand\getcurrentref[1]{\ifnumequal{\value{#1}}{0}{??}{\the\value{#1}}}
\newcommand{\getCurrentSectionNumber}{\getcurrentref{section}}
\newcommand{\sectionn}[1]{%
\refstepcounter{section}%
\section*{\thesection\quad #1}%
\sectionmark{#1}%
}
\newenvironment{myproof}[1][\proofname]{\proof[\bfseries #1: ]}{\endproof}
\makeatletter
\newcommand{\setword}[2]{\phantomsection#1\def\@currentlabel{\unexpanded{#1}}\label{#2}}
\makeatother
\newcommand{\idxterm}[1]{#1\ydindexauto{#1}}
\newcommand{\printtermindex}{\cleardoublepage\printindex}
\newcommand{\printclassnotesbibliography}[2][plain]{%
\cleardoublepage
\bibliographystyle{#1}%
\bibliography{#2}%
}
\tikzset{symbol/.style={draw=none,every to/.append style={edge node={node[sloped,allow upside down,auto=false]{$#1$}}}}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TABLE OF CONTENTS STYLING
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\contentsmargin{1cm}
\titlecontents{chapter}[9.0pc]{\addvspace{20pt}\begin{tikzpicture}[remember picture,overlay]\draw[fill=accentPrimary,draw=accentPrimary](-3.8,-.2)rectangle(-.4,.65);\pgftext[left,x=-3.3cm,y=0.2cm]{\color{white}\Large\sc\bfseries Chapter\ \thecontentslabel}\end{tikzpicture}\color{accentPrimary}\Large\sc\bfseries}{}{}{
\;\titlerule\;\large\sc\bfseries Page\ \thecontentspage\begin{tikzpicture}[remember picture,overlay]\end{tikzpicture}}
\titlecontents{section}[5pc]{\addvspace{3pt}}{\contentslabel[\thecontentslabel]{2pc}}{}{
\hfill\thecontentspage}[]
\setcounter{tocdepth}{1}
\makeatletter
\renewcommand{\tableofcontents}{\chapter*{\vspace*{-20\p@}\begin{tikzpicture}[remember picture,overlay]\draw[fill=accentPrimary,draw=accentPrimary](11.3,-.65)rectangle(16.75,1.1);\clip(8,-.75)rectangle(23,1);\pgftext[right,x=16cm,y=0.2cm]{\color{white}\Huge\sc\bfseries Contents}\end{tikzpicture}\vspace{10pt}}\markboth{Contents}{}\@starttoc{toc}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% HYPERREF
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\hypersetup{CJKbookmarks=true,colorlinks=true,citecolor=accentPrimary,linkcolor=accentPrimary,urlcolor=accentPrimary,bookmarksnumbered=true,bookmarksopen=true,breaklinks=true,pdfstartview=FitH}
\renewcommand{\proofname}{\textbf{Proof}}
\newcommand\mycommfont[1]{\footnotesize\ttfamily\textcolor{blue}{#1}}
\SetCommentSty{mycommfont}
\newcommand{\incfig}[1]{\def\svgwidth{\columnwidth}\import{./figures/}{#1.pdf_tex}}
\renewcommand\qedsymbol{\faQrcode}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% HEADERS & FOOTERS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\usepackage{fancyhdr}
\renewcommand{\chaptermark}[1]{\markboth{\MakeUppercase{\chaptername\ \thechapter.\ }#1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection.\ #1}}
\fancyhf{}\setlength{\headheight}{30pt}
\newsavebox{\ydbadgebox}
% Cache the badge drawing once to keep header rendering lightweight.
\AtBeginDocument{\sbox{\ydbadgebox}{\ydbadgecontent}}
\fancyhead[L]{\begin{minipage}[c]{\wd\ydbadgebox}\usebox{\ydbadgebox}\end{minipage}}
\fancyhead[C]{\chaptername\ \thechapter}
\fancyhead[R]{-\ \thepage\ -}
\fancyfoot[L]{\color{accentPrimary}{\url{https://y-d-1.github.io}}}
\makeatletter
\fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{-\ \thepage\ -}\renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{headings}{\fancyhf{}\fancyfoot[C]{-\ \thepage\ -}\renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{myheadings}{\fancyhf{}\fancyfoot[C]{-\ \thepage\ -}\renewcommand{\headrulewidth}{0pt}}
\makeatother

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% CUSTOM COMMANDS (GENERAL)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\id}{\mathrm{id}}
\newcommand{\taking}[1]{\xrightarrow{#1}}
\newcommand{\inv}{^{-1}}
\DeclareMathOperator{\diam}{diam}
\DeclareMathOperator{\ord}{ord}
\DeclareMathOperator{\Ln}{Ln}
\DeclareMathOperator*{\Res}{Res}
\newcommand{\defeq}{\overset{\mathrm{def}}{=}}
\newcommand{\ts}{\textsuperscript}
\newcommand{\dg}{^\circ}
\newcommand{\ii}{\item}
\newcommand{\liff}{\leftrightarrow}
\newcommand{\lthen}{\rightarrow}
\newcommand{\opname}{\operatorname}
\newcommand{\surjto}{\twoheadrightarrow}
\newcommand{\injto}{\hookrightarrow}
\newcommand{\On}{\mathrm{On}}
\DeclareMathOperator{\img}{im}
\DeclareMathOperator{\Img}{Im}
\DeclareMathOperator{\Arg}{Arg}
\DeclareMathOperator{\Rea}{Re}
\DeclareMathOperator{\coker}{coker}
\DeclareMathOperator{\rk}{rank}
\DeclareMathOperator{\diag}{diag}
\DeclareMathOperator{\Coker}{Coker}
\DeclareMathOperator{\Ker}{Ker}
\DeclareMathOperator{\rank}{rank}
\DeclareMathOperator{\Spec}{Spec}
\DeclareMathOperator{\Tr}{Tr}
\DeclareMathOperator{\pr}{pr}
\DeclareMathOperator{\ext}{ext}
\DeclareMathOperator{\pred}{pred}
\DeclareMathOperator{\dom}{dom}
\DeclareMathOperator{\ran}{ran}
\DeclareMathOperator{\Hom}{Hom}
\DeclareMathOperator{\Mor}{Mor}
\DeclareMathOperator{\End}{End}
\DeclareMathOperator{\Lap}{\mathcal{L}}
\DeclareMathOperator{\ind}{ind}
\DeclareMathOperator{\Var}{Var}
\DeclareMathOperator{\supp}{supp}
\DeclareMathOperator{\spn}{span}
\DeclareMathOperator{\Cov}{Cov}
\DeclareMathOperator{\E}{E}
\DeclareMathOperator{\hes}{Hess}
\DeclareMathOperator{\Isom}{Isom}
\DeclareMathOperator{\grad}{grad}
\DeclareMathOperator{\Area}{Area}
\DeclareMathOperator{\Alt}{Alt}
\DeclareMathOperator{\sgn}{sgn}
\DeclareMathOperator{\rot}{rot}
\DeclareMathOperator*{\esssup}{ess\sup}
\DeclareMathOperator{\Sym}{Sym}
\DeclareMathOperator{\vol}{Vol}
\DeclareMathOperator{\osc}{osc}
\DeclareMathOperator{\tr}{tr}
\DeclareMathOperator{\sign}{sign}
\DeclareMathOperator{\Aut}{Aut}
\DeclareMathOperator{\Inn}{Inn}
\DeclareMathOperator{\Syl}{Syl}
\DeclareMathOperator{\Gal}{Gal}
\DeclareMathOperator{\GL}{GL}
\DeclareMathOperator{\SO}{SO}
\DeclareMathOperator{\SL}{SL}
\DeclareMathOperator{\Ext}{Ext}
\DeclareMathOperator{\Tor}{Tor}
\newcommand{\eps}{\epsilon}
\newcommand{\veps}{\varepsilon}
\newcommand{\ol}{\overline}
\newcommand{\ul}{\underline}
\newcommand{\wt}{\widetilde}
\newcommand{\wh}{\widehat}
\newcommand{\vocab}[1]{\textbf{\color{blue} #1}}
\providecommand{\half}{\frac{1}{2}}
\newcommand{\dang}{\measuredangle}
\newcommand{\pp}[2]{\frac{\partial #1}{\partial #2}}
\newcommand{\dpp}[2]{\dfrac{\partial #1}{\partial #2}}
\newcommand{\tpp}[2]{\tfrac{\partial #1}{\partial #2}}
\newcommand{\ap}[2]{\left. #1\right|_{#2}}
\newcommand{\qedd}{\par\nobreak \hfill \qedsymbol}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% LETTER FONTS & NUMBER SETS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\kb}{\mathfrak b}
\newcommand{\kg}{\mathfrak g}
\newcommand{\kh}{\mathfrak h}
\newcommand{\kn}{\mathfrak n}
\newcommand{\ku}{\mathfrak u}
\newcommand{\kz}{\mathfrak z}
\newcommand{\gl}{\opname{\mathfrak{gl}}}
\renewcommand{\sl}{\opname{\mathfrak{sl}}}
\newcommand{\SA}{\mathcal A}
\newcommand{\SB}{\mathcal B}
\newcommand{\SC}{\mathcal C}
\newcommand{\SF}{\mathcal F}
\newcommand{\SG}{\mathcal G}
\newcommand{\SH}{\mathcal H}
\newcommand{\OO}{\mathcal O}
\newcommand{\SP}{\mathcal P}
\newcommand{\SCA}{\mathscr A}
\newcommand{\SCB}{\mathscr B}
\newcommand{\SCC}{\mathscr C}
\newcommand{\SCD}{\mathscr D}
\newcommand{\SCE}{\mathscr E}
\newcommand{\SCF}{\mathscr F}
\newcommand{\SCG}{\mathscr G}
\newcommand{\SCH}{\mathscr H}
\newcommand{\rd}{{\rm d}}
\newcommand{\km}{\mathfrak m}
\newcommand{\kp}{\mathfrak p}
\newcommand{\kq}{\mathfrak q}
\DeclareMathOperator{\Graph}{Graph}
\DeclareMathOperator{\rel}{rel}
\newcommand{\RR}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{R}}{\mathbb{R}^{#1}}}}
\newcommand{\NN}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{N}}{\mathbb{N}^{#1}}}}
\newcommand{\ZZ}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{Z}}{\mathbb{Z}^{#1}}}}
\newcommand{\QQ}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{Q}}{\mathbb{Q}^{#1}}}}
\newcommand{\CC}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{C}}{\mathbb{C}^{#1}}}}
\newcommand{\PP}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{P}}{\mathbb{P}^{#1}}}}
\newcommand{\HH}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{H}}{\mathbb{H}^{#1}}}}
\newcommand{\FF}[1][]{\ensuremath{\ifstrempty{#1}{\mathbb{F}}{\mathbb{F}^{#1}}}}
\newcommand{\EE}{\ensuremath{\mathbb{E}}}
\newcommand{\charin}{\text{ char }}

% Blackboard bold
\ExplSyntaxOn
\clist_const:Nn \c_yd_upper_letters_clist
	{ A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z }
\clist_const:Nn \c_yd_lower_letters_clist
	{ a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z }

\cs_new_protected:Npn \yd_define_letter_family:nnn #1#2#3
	{
		\exp_args:Ne \clist_map_inline:nn {#3}
			{
				\exp_args:Nc \newcommand { #1##1 } { #2{##1} }
			}
	}

% Blackboard bold
\yd_define_letter_family:nnn {bb} {\mathbb} {\c_yd_upper_letters_clist}

% Calligraphic
\yd_define_letter_family:nnn {mc} {\mathcal} {\c_yd_upper_letters_clist}

% Bold
\yd_define_letter_family:nnn {bm} {\boldsymbol} {\c_yd_upper_letters_clist}
\yd_define_letter_family:nnn {bm} {\boldsymbol} {\c_yd_lower_letters_clist}

% Script
\yd_define_letter_family:nnn {s} {\mathscr} {\c_yd_upper_letters_clist}

% Fraktur
\yd_define_letter_family:nnn {mf} {\mathfrak} {\c_yd_upper_letters_clist}
\yd_define_letter_family:nnn {mf} {\mathfrak} {\c_yd_lower_letters_clist}
\ExplSyntaxOff

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% DERIVATIVES & DELIMITERS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\DeclarePairedDelimiter{\abs}{\lvert}{\rvert}
\DeclarePairedDelimiter{\norm}{\lVert}{\rVert}
\DeclarePairedDelimiter{\ceil}{\lceil}{\rceil}
\DeclarePairedDelimiter{\floor}{\lfloor}{\rfloor}
\DeclarePairedDelimiter{\round}{\lfloor}{\rceil}
\makeatletter
\newsavebox\diffdbox
\newcommand{\slantedromand}{{\mathpalette\makesl{d}}}
\newcommand{\makesl}[2]{%
\begingroup
\sbox{\diffdbox}{$\mathsurround=0pt#1\mathrm{#2}$}%
\ifdefined\pdfsave
\pdfsave\pdfsetmatrix{1 0 0.2 1}\rlap{\usebox{\diffdbox}}\pdfrestore
\else
\rlap{\usebox{\diffdbox}}%
\fi
\hskip\wd\diffdbox
\endgroup
}
\newcommand{\dd}[1][]{\ensuremath{\mathop{}\!\ifstrempty{#1}{\mathrm{d}\@ifnextchar^{\hspace{0.2ex}}{\hspace{0.1ex}}}{\mathrm{d}\hspace{0.2ex}^{#1}}}}
\newcommand{\innerp}[2]{\langle #1, #2 \rangle}
\ProvideDocumentCommand\dv{o m g}{\ensuremath{\IfValueTF{#3}{\IfNoValueTF{#1}{\frac{\dd #2}{\dd #3}}{\frac{\dd^{#1} #2}{\dd #3^{#1}}}}{\IfNoValueTF{#1}{\frac{\dd}{\dd #2}}{\frac{\dd^{#1}}{\dd #2^{#1}}}}}}
\providecommand*{\pdv}[3][]{\frac{\partial^{#1}#2}{\partial#3^{#1}}}
\makeatother
\usepackage{yhmath}
\let\oldleq\leq
\let\oldgeq\geq
\renewcommand{\leq}{\leqslant}
\renewcommand{\geq}{\geqslant}
\setlist[enumerate,1]{label={(\arabic*)},ref=\thesection.\arabic*}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% COVER PAGE (OPTIONAL)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Keep this block at the end so it is easy to locate and customize.
\newcommand{\EnableCoveringTitle}{\coveringtitlepagetrue}
\newcommand{\DisableCoveringTitle}{\coveringtitlepagefalse}
\makeatletter
\newcommand{\coveringtitletext}{}
\newcommand{\SetCoveringTitle}[1]{\gdef\coveringtitletext{#1}}
\newcommand{\coveringtitlecontent}{\ifx\coveringtitletext\@empty\@title\else\coveringtitletext\fi}
\newcommand{\coveringauthortext}{}
\newcommand{\SetCoveringAuthor}[1]{\gdef\coveringauthortext{#1}}
\newcommand{\coveringauthorcontent}{\ifx\coveringauthortext\@empty\@author\else\coveringauthortext\fi}
\makeatother
\newcommand{\coveringtitlepage}{%
	\begin{titlepage}
		\begin{tikzpicture}[remember picture, overlay]
			\def\textnode[##1]##2;{\node[anchor=west,align=left,##1]##2;}
			\fill[left color = bg@second] (current page.north west) rectangle (current page.south east);
			\fill[bg@main] (current page.south east) rectangle ++(-0.9\paperwidth, 0.69\paperheight)coordinate(t1);
			\fill[bg@third] (t1) rectangle ++(-0.1\paperwidth, -0.137\paperheight);
			\draw[white, very thick] (current page.north west) ++ (.1\paperwidth, 0) -- ++ (0, -\paperheight);
			\draw[white, very thick] (current page.north west) ++ (0, -.31\paperheight) -- ++ (\paperwidth, 0);
			\draw[white, very thick] (current page.north west) ++ (0, -.447\paperheight) -- ++ (.1\paperwidth, 0);
			\textnode[text = text@third, font = \LARGE] at ([shift = {(.1\paperwidth + .5cm, -.95cm)}]current page.north west) {YD1's Class Notes};
			\textnode[text = text@main, scale = 5, anchor = north east] at ([]current page.north east) {YCN};
			\textnode[text = text@second, anchor =south west,scale = 2.4] at ([xshift = .5cm,yshift=.5cm]t1) {\coveringauthorcontent};
			\textnode[text = text@second, anchor = north west, scale = 5, text width = .72\paperwidth] at ([xshift = 0cm,yshift=-1cm]t1) {\coveringtitlecontent};
			\textnode[anchor = south east, scale = 2] at ([shift ={(-1,1)}]current page.south east) {\faSkullCrossbones{} Math};
		\end{tikzpicture}
	\end{titlepage}
}

\AtBeginDocument{\ifcoveringtitlepage\renewcommand{\maketitle}{\coveringtitlepage}\fi}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% END OF FILE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
