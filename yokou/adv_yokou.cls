%
% 専攻科特別研究予稿用スタイルファイル
% @author kogekoge
% @version 1.0
% @date Jan. 27, 2020
%

\NeedsTeXFormat{pLaTeX2e}
\ProvidesClass{adv_yokou}

\LoadClass[a4paper,10pt]{jsarticle}

%\RequirePackage{fleqn}
%\RequirePackage{a4j}

\pagestyle{empty}	% ページ番号はいらないらしい

\twocolumn			% 二段組の設定
\sloppy				% 常に行揃え
\flushbottom		% 下詰め
\setlength{\topmargin}{20mm}
\addtolength{\topmargin}{-1in}
\setlength{\oddsidemargin}{20mm}
\addtolength{\oddsidemargin}{-1in}
\setlength{\evensidemargin}{20mm}
\addtolength{\evensidemargin}{-1in}
\setlength{\columnsep}{5mm}
\setlength{\columnseprule}{0mm}
\setlength{\textwidth}{170mm}
\setlength{\textheight}{257mm}
\setlength{\headsep}{0mm}
\setlength{\headheight}{0mm}
\setlength{\topskip}{0mm}

\renewcommand{\section}{\@startsection{section}{1}{\z@}%
	{0.1\Cvs \@plus.0\Cdp \@minus.0\Cdp}%
	{0.0\Cvs \@plus.0\Cdp}%
	{\reset@font\large\bfseries}
}
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
	{0\Cvs \@plus.0\Cdp \@minus.0\Cdp}%
	{0.0\Cvs \@plus.0\Cdp}%
	{\reset@font\bfseries}
}

%\newcommand{\jtitle}[1]{{\title{\Underline{#1}}}}
%\newcommand{\gsubject}[1]{{\subject{\Underline{#1}}}}
%\newcommand{\gauthor}[1]{{\author{\Underline{#1}}}}

% 変数設定
\def\jtitle#1{\gdef\@jtitle{#1}}
\def\etitle#1{\gdef\@etitle{#1}}
\def\jboss#1{\gdef\@jboss{#1}}

\def\eboss#1{\gdef\@eboss{#1}}

\def\jauthor#1{\gdef\@jauthor{#1}}
\def\eauthor#1{\gdef\@eauthor{#1}}
\def\keywords#1{\gdef\@keywords{#1}}

\def\@maketitle{%
\begin{center}%
\let\footnote\thanks
  {\Large \bfseries  \@jtitle} \par %
  \setcounter{footnote}{1}%
  {\large \@jauthor\footnote{\normalsize システム創成工学専攻学生}} \par %
  {\large 指導教員 \@jboss\footnote{\normalsize 情報工学科教員}} \par %
  {\large \bfseries \@etitle} \par %
  {\large \@eauthor } \par %
  \vskip 1.0em%
  \setcounter{footnote}{1}%
  \begin{minipage}{156mm} % 210 - (27 * 2) = 156
    {\itshape \bfseries Abstract:}  %
    {\rmfamily \input{../body/abstract.tex}} \par %
    {\itshape \bfseries Key Word:} \@keywords %
  \end{minipage}
\end{center}%
\par\vskip 1.0em
}
