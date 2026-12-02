\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{shadowdark}[2026/12/01 Shadowdark template by PhiMy]

\def\l@ngg{british}
\DeclareOption{german}{\edef\l@ngg{\l@ngg,ngerman}}
\DeclareOption{english}{\edef\l@ngg{\l@ngg,british}}
\DeclareOption{USenglish}{\edef\l@ngg{\l@ngg,USenglish}}

\newdimen\top@margin
\newdimen\side@margin
\newdimen\bottom@margin
\top@margin=12mm
\side@margin=12mm
\bottom@margin=15mm
\def\line@spread{15}
\DeclareOption{compact}{%
	\top@margin=7mm
	\side@margin=6mm
	\bottom@margin=10mm
	\def\line@spread{14}
}

\PassOptionsToClass{a5paper,twoside}{minimal}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{minimal}}
\ProcessOptions\relax
\LoadClass{minimal}

\RequirePackage[hidelinks]{hyperref}

\RequirePackage[\l@ngg]{babel}
\RequirePackage{autotype}

\RequirePackage[a5paper, includeheadfoot, margin=\side@margin, top=\top@margin, bottom=\bottom@margin]{geometry}
\RequirePackage[twoside]{fancyhdr}
\pagestyle{fancy}
\footskip=0.5\bottom@margin % for the page numbers
\renewcommand{\headrulewidth}{0pt}
\fancyfoot{} % clear all footer fields
\fancyfoot[LE,RO]{\thepage}

\RequirePackage{fontspec}
\defaultfontfeatures{Ligatures=TeX}

\setmainfont[%
	NFSSFamily=Montserrat,
	Path=\CurrentFilePath/Fonts/Montserrat/static/,
	ItalicFont=Montserrat-MediumItalic,
	BoldFont=Montserrat-Bold,
	BoldItalicFont=Montserrat-BoldItalic
]{Montserrat-Medium.ttf}

\newfontfamily\frakfont[%
	NFSSFamily=JSL Blackletter,
	Path=\CurrentFilePath/Fonts/
]{JBLACK.TTF}

\newfontfamily\ugly@font{OldNewspaperFont.ttf}[%
	NFSSFamily=uglyfont,
	Path=\CurrentFilePath/Fonts/
]
% Hack für Old Newspaper Font, da dort die Umlaute und ß fehlen:
\RequirePackage{newunicodechar}
\newunicodechar{Ä}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		\accent168A% Ersetzung in der Spezialschrift
	\else
		\char196%
	\fi
}
\DeclareLowercaseMapping{196}{ä}
\newunicodechar{Ö}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		\accent168O% Ersetzung in der Spezialschrift
	\else
		\char214%
	\fi
}
\DeclareLowercaseMapping{214}{ö}
\newunicodechar{Ü}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		\accent168U% Ersetzung in der Spezialschrift
	\else
		\char220%
	\fi
}
\DeclareLowercaseMapping{220}{ü}
\newunicodechar{ä}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		\accent168a% Ersetzung in der Spezialschrift
	\else
		\char228%
	\fi
}
\DeclareUppercaseMapping{228}{Ä}
\newunicodechar{ö}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		\accent168o% Ersetzung in der Spezialschrift
	\else
		\char246%
	\fi
}
\DeclareUppercaseMapping{246}{Ö}
\newunicodechar{ü}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		\accent168u% Ersetzung in der Spezialschrift
	\else
		\char252%
	\fi
}
\DeclareUppercaseMapping{252}{Ü}
\newunicodechar{ß}{%
	\ifnum\pdf@strcmp{\f@family}{uglyfont}=0
		ss% Ersetzung in der Spezialschrift
	\else
		\char223%
	\fi
}
\DeclareUppercaseMapping{223}{SS}
\newcommand\uglyfont[1]{{\ugly@font #1}}

\newcommand\shadowbox[3]{%
	\raisebox{0.05em}{\hbox to 0pt{\textcolor{#1}{#3}}}\kern0.05em\textcolor{#2}{#3}%
}
\newcommand\ShadowDark{\hbox to \linewidth{%
	\frakfont\fontsize{73}{73}\selectfont
	\shadowbox{black}{darkviolet}{Shadow}\kern-0.05em\shadowbox{darkviolet}{black}{Dark}
}}
\newcommand\subheading[1]{{\fontsize{16}{19.2}\fontseries{b}\fontshape{sc}\selectfont #1}}
\newcommand\bigheading[1]{{\fontsize{21}{25.2}\fontseries{b}\fontshape{sc}\selectfont #1}}
\newcommand\heading[1]{\goodbreak\vskip1em plus 0.5em minus 0.25em{\frakfont\fontsize{22}{26}\selectfont #1}\nobreak\vskip-1ex}%\\[0.2\baselineskip]}
\renewcommand\normalsize{\fontsize{10}{\line@spread}\selectfont}
\newcommand\footnotesize[1]{{\fontsize{8}{10}\selectfont#1}}

\setlength\parindent{0pt}
\setlength\parskip{1em plus 2pt minus 2pt}

\newcommand\labelitemi{{\textbullet}~}
%\setlength\itemindent{1em}
%\setlength\labelsep{0.5em}
\setlength\itemsep{4pt plus 4pt minus 4pt}
\let\item@ze\itemize
\renewcommand\itemize{%
	\item@ze
	\setlength{\itemindent}{1em}
	\setlength{\labelwidth}{0.35em}
	\setlength{\labelsep}{0.15em}
}

\RequirePackage{tabularray}
\RequirePackage{graphicx}

\RequirePackage[table]{xcolor}
\definecolor{darkviolet}{RGB}{112,71,126}
\definecolor{creme}{RGB}{244,236,230}
\RequirePackage{multicol}
\setlength\columnsep{6mm}%{4mm}%

\setlength{\arrayrulewidth}{1pt}
%\renewcommand\arraystretch{1.2}

\newcommand\bla[1][\ldots]{\unskip~\textcolor{red}{\textbf{[#1]}}\@latex@warning{bla #1 (kl. Platzhalter)} }
\newcommand\blabla[1][\ldots]{\leavevmode\textcolor{red}{\textbf{[#1]}}\@latex@warning{blabla ... (gr. Platzhalter)}\par}

\newcommand{\tableofcontents}{%
	\section[]{\contentsname}
	\@starttoc{toc}
	\vskip0pt plus 2em\hbox{}
}
\newbox\aux@box
\newdimen\auxdim
\newdimen\auxdimi
\newcount\col@number@before
\newcount\section@label@num
\newcommand\contentslinechapter[1]{%
	\advance\section@label@num by 1
	\phantomsection\label{sec.\the\section@label@num}
	\addtocontents{toc}{\hyperref[sec.\the\section@label@num]{\textbf{#1 \hfill \thepage}}\nobreak\vskip5pt\hrule height 1pt width \linewidth\goodbreak\vskip0pt}
}
\newcommand\contentslinesection[1]{%
	\advance\section@label@num by 1
	\phantomsection\label{sec.\the\section@label@num}
%	\addcontentsline{toc}{section}{\newline #1 \hfill}%
	\addtocontents{toc}{\hyperref[sec.\the\section@label@num]{#1 \hfill \thepage}\vskip0pt}
}
\newcommand\chapter[2]{%
	\end{multicols}
	\cleardoublepage
%	\thispagestyle{empty}
	\contentslinechapter{#1}
	\begin{center}
		\hbox{}
		\vfill
		{\frakfont\fontsize{50}{60}\selectfont #1}\\
		\includegraphics[width=\textwidth]{../Ornaments/Shadowdark_ChapterLine.png}
		\vskip-17pt
		\includegraphics[width=0.67\textwidth]{../Ornaments/Shadowdark_ChapterOrnament.png}
		\vfill
		\vfill
		\Dictum{#2}
		\vfill
		\hbox{}
	\end{center}
	\clearpage
	\begin{multicols}{2}
}
\def\section@tag{section}
\newcommand\section[2][\section@tag]{%
	\col@number@before=\col@number
	\ifnum\col@number>1
		\end{multicols}
	\fi
	\clearpage%
	\ifx#1\empty\else
		\ifx#1\section@tag
%			\addtocontents{toc}{#2 \hfill \thepage\vskip0pt}
			\contentslinesection{#2}
		\else
			\contentslinechapter{#2}
		\fi%
	\fi%
	\auxdim=\pagewidth
	\advance\auxdim by -12.4mm
	\setbox\aux@box=\hbox{\fboxsep=6.2mm\colorbox{black}{%
		\hbox to \auxdim{\hss\uglyfont{\fontsize{40}{48}\selectfont\strut\textcolor{white}{#2}}\hss}
	}}%
	\wd\aux@box=\textwidth%
	\auxdim=\ht\aux@box
	\advance\auxdim by -\top@margin
	\ht\aux@box=\auxdim
	\leavevmode\kern-\top@margin\usebox\aux@box

	\ifnum\col@number@before>1
		\begin{multicols}{\col@number@before}
	\fi
}
\newcommand\subsection[1]{%
	\goodbreak\par
	\textbf{\fontsize{12}{\line@spread}\selectfont\MakeUppercase{#1}}\nobreak\\
}
\newcommand\Dictum[1]{% TODO: Weiß auf schwarzem Hintergrund!
	{\centering
		\vskip-5pt
		\setbox\aux@box=\hbox to \linewidth{\hss\includegraphics[width=1.125\linewidth]{../Ornaments/Shadowdark_BG_Dictum.png}\hss}
		\usebox\aux@box
		\setbox\aux@box=\vbox{
			\fontsize{12}{15.7}\selectfont
			\textcolor{white}{\uglyfont{#1}}
		}
		\auxdim=0.5\ht\aux@box
		\advance\auxdim by 44pt
		\vskip-\auxdim
		\usebox\aux@box
		\auxdim=-0.5\ht\aux@box
		\advance\auxdim by 33pt
		\vskip\auxdim
	}
}

\newcommand\darkHeaderOneColumnOneLine[1]{% TODO: mehrere Zeilen!
	\begin{minipage}{\linewidth}
		\setbox\aux@box=\hbox to 0pt{\includegraphics[width=\linewidth]{../Ornaments/Shadowdark_BG_1Column1Line}}
		\auxdim=0.5\ht\aux@box
		\usebox\aux@box
		\advance\auxdim by 12pt % halbe Boxhöhe + Schriftgröße?
		\vskip-\auxdim
		\hbox to \linewidth{\hss%
			\vline height 16pt depth 7pt width 0pt%
			\fontsize{13}{17}\selectfont%
			\textcolor{white}{%
				\textbf{\MakeUppercase{#1}}%
			}%
			\hss}%
	\end{minipage}%
}
\newcommand\darkHeaderTextwidth[1]{%
	\setbox\aux@box=\vbox{\hbox to \linewidth{\hss%
		\vline height 16pt depth 7pt width 0pt%
		\fontsize{13}{17}\selectfont%
		\textcolor{white}{%
			\textbf{\MakeUppercase{#1}}%
		}%
	\hss}}%
	\auxdim=\ht\aux@box
	\ifdim\auxdim>17pt
		\darkHeaderDummy{#1}% TODO: mehrere Zeilen!
	\else
		\begin{minipage}{\linewidth}
			\setbox\aux@box=\hbox to \linewidth{\hss\includegraphics[width=1.125\linewidth]{../Ornaments/Shadowdark_BG_Textwidth1Line}\hss}
			\auxdim=0.5\ht\aux@box
			\usebox\aux@box%\newline
			\advance\auxdim by 12pt % halbe Boxhöhe + Schriftgröße?
			\vskip-\auxdim
			\hbox to \linewidth{\hss%
				\vline height 16pt depth 7pt width 0pt%
				\fontsize{13}{17}\selectfont%
				\textcolor{white}{%
					\textbf{\MakeUppercase{#1}}%
				}%
			\hss}%
%			\vskip0.5\auxdimi
		\end{minipage}%
	\fi
}
\newcommand\darkHeaderDummy[1]{% TODO: Bild als Hintergrund!
	\fboxsep=0pt
	\colorbox{black}{%
		\vline height 16pt depth 7pt width 0pt%
		\fontsize{13}{17}\selectfont%
		\hbox to \linewidth{\hss%
			\textcolor{white}{%
				\textbf{\MakeUppercase{#1}}%
			}%
			\hss}%
	}%
}
\newcommand\darkHeader[1]{%
	\ifdim\linewidth<\textwidth
		\darkHeaderOneColumnOneLine{#1}% TODO: mehrere Zeilen!
	\else
		\darkHeaderTextwidth{#1}%
	\fi
}
\newcommand\textheadline[1]{%
	\darkHeader{#1}\\[1ex]
}
\newcommand\tableheadline[2]{%
	\multicolumn{#1}{@{}c@{}}{%
		\darkHeader{#2}%
	}\\
}

\newenvironment{table}[4][]{% [extra Def.], Spaltendef., Anz. Spalten, Titel
	\begin{tblr}{colspec={#2}, hspan=even, hline{3-Y}={1pt}, colsep=0pt, rows={m}, rowsep=0.875pt, row{2}={font=\bfseries}, #1}
		\SetCell[c=#3]{c} \darkHeader{#4} \\
}{%
	\end{tblr}
}
\newenvironment{widetable}[3]{% TODO: klappt noch nicht
	\global\col@number@before=\col@number
	\ifnum\col@number>1
		\end{multicols}
	\fi
	\begin{longtable}{#1}
}{%
	\end{longtable}
	\ifnum\col@number@before>1
		\begin{multicols}{2}
	\fi
}

\newcommand\SpellsKnownTable[2]{% Anzahl Zauber auf Stufe 1, Überschrift
	\ifcase#1
	\begin{table}[column{1}={font=\bfseries}, row{3}={font=\bfseries}]{cccc}{4}{#2}
		\SetCell[c=4]{c} \iflanguage{ngerman}{Bekannte Zauber je Grad}{Spells Known By Spell Tier} \\
		\clap{\iflanguage{ngerman}{Stufe}{Level}}&	1	&	2	&	3\\
		1	&   --	&  --	&  --\\
		2	&  	1	&  --	&  --\\
		3	&   2	&  --	&  --\\
		4	&  	3	&  --	&  --\\
		5	&  	3	&  1	&  --\\
		6	&  	3	&  2	&  --\\
		7	&  	3	&  3	&  --\\
		8	&  	3	&  3	&  1\\
		9	&  	3	&  3	&  2\\
		10	&  	3	&  3	&  3\\
	\end{table}
	\or
	\begin{table}[column{1}={font=\bfseries}, row{3}={font=\bfseries}]{cccccc}{6}{#2}
		\SetCell[c=6]{c} \iflanguage{ngerman}{Bekannte Zauber je Grad}{Spells Known By Spell Tier} \\
		\clap{\iflanguage{ngerman}{Stufe}{Level}}&	1	&	2	&	3	&	4	&	5\\
		1	&   1	&  --	&  --	&  --	&	--\\
		2	&  	2	&  --	&  --	&  --	&	--\\
		3	&   2	&  1	&  --	&  --	&	--\\
		4	&  	2	&  2	&  --	&  --	&	--\\
		5	&  	2	&  2	&  1	&  --	&	--\\
		6	&  	2	&  2	&  2	&  --	&	--\\
		7	&  	2	&  2	&  2	&  1	&	--\\
		8	&  	2	&  2	&  2	&  2	&	--\\
		9	&  	2	&  2	&  2	&  2	&	1\\
		10	&  	2	&  2	&  2	&  2	&	2\\
	\end{table}
	\or
	\begin{table}[column{1}={font=\bfseries}, row{3}={font=\bfseries}]{cccccc}{6}{#2}
		\SetCell[c=6]{c} \iflanguage{ngerman}{Bekannte Zauber je Grad}{Spells Known By Spell Tier} \\
		\clap{\iflanguage{ngerman}{Stufe}{Level}}&	1	&	2	&	3	&	4	&	5\\
		1	&   2	&  --	&  --	&  --	&	--\\
		2	&  	3	&  --	&  --	&  --	&	--\\
		3	&   3	&  1	&  --	&  --	&	--\\
		4	&  	3	&  2	&  --	&  --	&	--\\
		5	&  	3	&  2	&  1	&  --	&	--\\
		6	&  	3	&  2	&  2	&  --	&	--\\
		7	&  	3	&  3	&  2	&  1	&	--\\
		8	&  	3	&  3	&  2	&  2	&	--\\
		9	&  	3	&  3	&  2	&  2	&	1\\
		10	&  	3	&  3	&  3	&  2	&	2\\
	\end{table}
	\or
	\begin{table}[column{1}={font=\bfseries}, row{3}={font=\bfseries}]{cccccc}{6}{#2}
		\SetCell[c=6]{c} \iflanguage{ngerman}{Bekannte Zauber je Grad}{Spells Known By Spell Tier} \\
		\clap{\iflanguage{ngerman}{Stufe}{Level}}&	1	&	2	&	3	&	4	&	5\\
		1	&   3	&  --	&  --	&  --	&	--\\
		2	&  	4	&  --	&  --	&  --	&	--\\
		3	&   4	&  1	&  --	&  --	&	--\\
		4	&  	4	&  2	&  --	&  --	&	--\\
		5	&  	4	&  2	&  1	&  --	&	--\\
		6	&  	4	&  3	&  2	&  --	&	--\\
		7	&  	4	&  3	&  2	&  1	&	--\\
		8	&  	4	&  4	&  2	&  2	&	--\\
		9	&  	4	&  4	&  3	&  2	&	1\\
		10	&  	4	&  4	&  4	&  2	&	2\\
	\end{table}
	\fi
}

\newenvironment{Spell}[5]{% Name, Grad, Liste(n), Dauer, Reichweite
	\removelastskip\vskip0em plus 1fil\penalty0\vskip1em plus -1fil minus 1em
	\textheadline{#1}% TODO: Zeilenumbruch vermeiden!
	\textit{Grad~#2, #3}\\[1ex]
	\textbf{Dauer:} #4\\[1ex]
	\textbf{Reichweite:} #5\\[1ex]
}{%
	%\goodbreak\bigskip
}

\newcount\Monster@STRmod
\newcount\Monster@DEXmod
\newcount\Monster@CONmod
\newcount\Monster@INTmod
\newcount\Monster@WISmod
\newcount\Monster@CHAmod
\newenvironment{Monster}[2]{% Name, Beschr.
	\goodbreak\bigskip
	\textheadline{#1}
	\textit{#2}\\[1ex]
	\def\Monster@AC{10}%
	\def\Monster@HP{--}%
	\def\Monster@Attacks{--}%
	\def\Monster@Move{--}%
	\Monster@STRmod=0%
	\Monster@DEXmod=0%
	\Monster@CONmod=0%
	\Monster@INTmod=0%
	\Monster@WISmod=0%
	\Monster@CHAmod=0%
	\def\Monster@Align{N}%
	\def\Monster@Level{0}%
	\let\Monster@Traits\empty%
}{%
	\textbf{RK}~\Monster@AC, \textbf{TP}~\Monster@HP, \textbf{Ang}~\Monster@Attacks, \textbf{BW}~\Monster@Move,
	\textbf{S}~\ifnum\Monster@STRmod<0-\else+\fi\number\Monster@STRmod, \textbf{G}~\ifnum\Monster@DEXmod<0-\else+\fi\number\Monster@DEXmod,
	\textbf{K}~\ifnum\Monster@CONmod<0-\else+\fi\number\Monster@CONmod,
	\textbf{I}~\ifnum\Monster@INTmod<0-\else+\fi\number\Monster@INTmod,
	\textbf{W}~\ifnum\Monster@WISmod<0-\else+\fi\number\Monster@WISmod,
	\textbf{C}~\ifnum\Monster@CHAmod<0-\else+\fi\number\Monster@CHAmod,
	\textbf{Ges}~\Monster@Align, \textbf{St}~\Monster@Level 
	
	\Monster@Traits
}
\newcommand\AC[1]{\def\Monster@AC{#1}}
\newcommand\HP[1]{\def\Monster@HP{#1}}
\newcommand\Attacks[1]{\def\Monster@Attacks{#1}}
\newcommand\Movement[1]{\def\Monster@Move{#1}}
\newcommand\Modifiers[6]{%
	\Monster@STRmod=#1
	\Monster@DEXmod=#2
	\Monster@CONmod=#3
	\Monster@INTmod=#4
	\Monster@WISmod=#5
	\Monster@CHAmod=#6
}
\newcommand\Alignment[1]{\def\Monster@Align{#1}}
\newcommand\Level[1]{\def\Monster@Level{#1}}
\newcommand\Trait[2]{%
	\ifx\Monster@Traits\empty
		\edef\Monster@Traits{{#1:}~#2}%
	\else
		\edef\Monster@Traits{\Monster@Traits
			
			{#1:}~#2}
	\fi
}

\newenvironment{MagicItem}[1]{% Name
	\goodbreak\bigskip
	\textheadline{#1}% TODO: Zeilenumbruch vermeiden!
	\itshape
}{%
	\upshape
	\ifx\MagicItem@Bonus\empty\else%
		\\[1ex]
		\textbf{Bonus:}~\MagicItem@Bonus
	\fi
	\ifx\MagicItem@Benefit\empty\else%
		\\[1ex]
		\textbf{Vorteil:}~\MagicItem@Benefit
	\fi
}
\let\MagicItem@Bonus\empty
\newcommand\Bonus[1]{\def\MagicItem@Bonus{#1}}
\let\MagicItem@Benefit\empty
\newcommand\Benefit[1]{\def\MagicItem@Benefit{#1}}

\AtBeginDocument{%
	\hypersetup{pdftitle={\@title}, pdfauthor={\@author}}
	\normalsize
	\col@number@before=2
	\begin{multicols}{2}
}
\AtEndDocument{%
	\ifnum\col@number>1
		\end{multicols}
	\fi
}
