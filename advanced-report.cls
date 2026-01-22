%%
%% Class file for Research Paper of the Advanced course of Electronics and
%% Information Engineering
%%
%% Maintainer : Shin'ya Ueoka <ueoka@i-beam.org>
%% Version      : 1.0
%% Last Change  : version 1.0 <2014-01-06>
%%

\NeedsTeXFormat{pLaTeX2e}
\ProvidesClass{advanced-report}

\LoadClass[a4,12pt,notitlepage]{jsbook}
% \usepackage{array}
% \usepackage{multirow}
% \usepackage{amsthm}
% \usepackage{amsmath}
% \usepackage{amssymb}
% \usepackage{graphicx}
% \usepackage{setspace}
% \PassOptionsToPackage{normalem}{ulem}
% \usepackage{ulem}
% \usepackage[labelformat=simple]{subcaption}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Header and footer
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\pagestyle{plain}
\def\@evenhead{}
\def\@oddhead{}
\def\@evenfoot{\reset@font\hfil\thepage\hfil}
\def\@oddfoot{\reset@font\hfil\thepage\hfil}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Layout configuration
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\setlength{\baselineskip}{1.05\baselineskip}
\setlength{\textheight}{30\baselineskip}

\setlength{\headheight}{0pt}
\setlength{\headsep}{0pt}
\setlength{\marginparsep}{0pt}
\setlength{\marginparwidth}{0pt}

\setlength{\oddsidemargin}{4.6truemm}  %% 30mm - 1in
\setlength{\evensidemargin}{-1truein}
\addtolength{\evensidemargin}{\paperwidth}
\addtolength{\evensidemargin}{-\textwidth}
\addtolength{\evensidemargin}{-30truemm}

\setlength{\topmargin}{12pt}
\setlength{\footskip}{50pt}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Header and footer
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Section and chapter redefinition
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\renewcommand{\headfont}{\gtfamily\sffamily\bfseries}
\renewcommand{\prechaptername}{}
\renewcommand{\postchaptername}{.}


\renewcommand{\section}{%
  \if@slide\clearpage\fi
  \@startsection{section}{1}{\z@}%
  {\Cvs \@plus.5\Cdp \@minus.2\Cdp}% 前アキ
  {.5\Cvs \@plus.3\Cdp}% 後アキ
  {\normalfont\Large\bfseries\sffamily\headfont\raggedright}}

\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
  {\Cvs \@plus.5\Cdp \@minus.2\Cdp}% 前アキ
  {.5\Cvs \@plus.3\Cdp}% 後アキ
  {\normalfont\large\bfseries\sffamily\headfont}}

\def\@makechapterhead#1{\hbox{}%
  \vskip2\Cvs
  {\parindent\z@
   \raggedright
   \reset@font\Huge\bfseries\sffamily
   \leavevmode
   \ifnum \c@secnumdepth >\m@ne
     \setlength\@tempdima{\linewidth}%
    \if@mainmatter
     \setbox\z@\hbox{\@chapapp\thechapter\@chappos\hskip1zw}%
     \addtolength\@tempdima{-\wd\z@}%
     \unhbox\z@\nobreak
    \fi
     \vtop{\hsize\@tempdima#1}%
   \else
     #1\relax
   \fi}\nobreak\vskip3\Cvs}

\renewcommand{\chapter}{%
  \clearpage
  \plainifnotempty % [34m~E~C: \thispagestyle{pla
  \global\@topnum\z@
  \if@english \@afterindentfalse \else \@afterindenttrue \fi
  \secdef\@chapter\@schapter}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Font configure
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\renewcommand{\textbf}[1]{{\bfseries\sffamily#1}}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Title and abstract
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% macros
\def\etitle#1{\gdef\@etitle{#1}}
\def\teacher#1{\gdef\@teacher{#1}}
\def\eauthor#1{\gdef\@eauthor{#1}}
\def\abstract#1{\gdef\@abstract{#1}}
\def\keywords#1{\gdef\@keywords{#1}}

\def\@maketitle{%
  \begin{center}

  \pagestyle{empty} %
  {\huge システム創成工学専攻} \\
  \vskip 2pt
  {\normalsize Department of Systems Innovation \\ Advanced Information System Course} %
  \vskip 32pt
  {\huge 令和7年度 専攻科特別研究論文} %
  \vskip 36pt
  \parbox{.95\hsize}{ \centering \huge
    \vbox to3zw{\hsize\hsize \vfil \@title}
    \vskip 4pt
    \hrule
    \vbox to3zw{\hsize\hsize \vfil \@etitle}
    \vskip 14pt
    \hrule
  }
  \vskip 54pt
  \begin{tabular}[t]{lc} %
  {\huge 指導教員名  } & {\huge \@teacher} \\ \cline{2-2} \\%
  {\huge 論文提出者名} & {\huge \@author } \\ \cline{2-2}%
  \end{tabular}%
  \\
  \vfill
  {\normalsize 独立行政法人 国立高等専門学校機構} \\ %
  \vskip 4pt
  {\LARGE 奈良工業高等専門学校 専攻科}\\
  {\normalsize National Institute of Technology, Nara College  \\
  Faculty of Advanced Engineering
}
  \newpage %

  \cleardoublepage{}

  {\huge \@title} \vskip 2pt
  {\normalsize \@etitle} \vskip 16pt

  {\huge \@author} \vskip 4pt
  {\huge \@eauthor} \vskip 16pt

  {\normalsize 独立行政法人 国立高等専門学校機構 \\
    奈良工業高等専門学校 専攻科 システム創成工学専攻 \\
    大和郡山市矢田町22番地（〒 639-1080） \\
    National Institute of Technology, Nara College, Faculty of Advanced Engineering \\
    22 Yatacho, Yamatokoriyama, Nara 639-1080, Japan }
  \vskip 2em%
  \end{center}

  \pagenumbering{roman}

  \vfill

  \begin{spacing}{0.8}
  { \small \noindent {\itshape\bfseries Abstract---} \@abstract } \\
  \end{spacing}

  \noindent {\itshape\bfseries Keywords---} \@keywords

  \cleardoublepage{}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Misc macros
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\newcommand\acknowledgements{
  \chapter*{謝辞}\addcontentsline{toc}{chapter}{謝辞}
}
