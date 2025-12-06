\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kthphdthesis}[2025/03/23 KTH PhD Thesis formatting]

\newif\ifgfivepaper

\DeclareOption{a4paper}{\gfivepaperfalse}
\DeclareOption{g5paper}{\gfivepapertrue}

\newif\iffinal
\finalfalse
\DeclareOption{final}{\finaltrue}

%% Send any unknown option to the report class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}

% Forward 'final' explicitly if it was set
\iffinal
  \PassOptionsToClass{final}{report}
\fi

\ProcessOptions\relax

\ifgfivepaper
  \LoadClass[12pt]{report}
\else
  \LoadClass[12pt]{report}
\fi

\setlength{\parskip}{1.25pt} % 1.25 * 0.8

% Make it possible to conditionally depend on the TeX-engine used
\RequirePackage{ifxetex}
\RequirePackage{ifluatex}
\newif\ifxeorlua
\ifxetex\xeorluatrue\fi
\ifluatex\xeorluatrue\fi

%% Load other packages

% \ifxeorlua
%   \RequirePackage{polyglossia}
%   \setmainlanguage{english}
%   \setotherlanguage{swedish}
% \else
%   \RequirePackage[utf8]{inputenc}
\RequirePackage[swedish,main=english]{babel}
%\fi

\ifgfivepaper
  \RequirePackage[paperwidth=169mm,paperheight=239mm,twoside,
    top=29mm,bottom=24mm,inner=35mm,outer=18mm,
    headsep=10mm,headheight=10mm,footskip=10mm]{geometry} 
\else
  \RequirePackage[a4paper,twoside,
    top=36mm,bottom=30mm,inner=43mm,outer=22mm,
    headsep=15mm,headheight=6mm,footskip=25mm]{geometry} % Set paper and contents dimensions
\fi

\RequirePackage{kthcolors}
\RequirePackage[pdfusetitle]{hyperref}

\hypersetup{
    final,
    hidelinks,
    %draft, % Uncomment to remove all links (useful for printing in black and white)
    linktocpage=true,
    breaklinks=true, 
    bookmarks=false,
    bookmarksnumbered,
    urlcolor=kth-digitalblue,
    linkcolor=kth-digitalblue,
    citecolor=kth-green, % Link colors
    %pdftitle={Secure Federated Learning in 5G Mobile Networks}, % PDF title
    %pdfauthor={Martin Isaksson}, % PDF Author
    %pdfsubject={}, % PDF Subject
    %pdfkeywords={}, % PDF Keywords
    pdfcreator={XeLaTeX}, % PDF Creator
    pdfproducer={XeLaTeX with hyperref} % PDF producer
}

\iffinal
  \hypersetup{colorlinks=false}
\else
  \hypersetup{colorlinks=true}
\fi

\g@addto@macro\UrlBreaks{\do\-}

\RequirePackage{enumitem}
\setlist{itemsep=0em, topsep=0em, left=2em}
%\setlist[enumerate]{left=2em}

\RequirePackage{afterpage}
\RequirePackage{fancyhdr} % Take control of headers and footers
\RequirePackage{emptypage} % Supress page numbers on otherwise empty pages

\RequirePackage{pdfpages} % Used to include the preformatted KTH cover pages

\RequirePackage{titlesec} % Redefine the appearance of headers
% === Patch to circumvent a bug in the titlesec package version 2.10.1
\@ifpackagelater{titlesec}{2016/03/21}{%
 % Package titlesec is on version 2.10.2 or higher, nothing to do %
}{%
 % Check if package titlesec is on version 2.10.1 %
 \@ifpackagelater{titlesec}{2016/03/15}{%
  % Package titlesec on version 2.10.1, patch accordingly %
  \RequirePackage{etoolbox}%
  \patchcmd{\ttlh@hang}{\parindent\z@}{\parindent\z@\leavevmode}{}{}%
  \patchcmd{\ttlh@hang}{\noindent}{}{}{}%
 }{%
  % Package titlsecon is on version 2.10.0 or lower, nothing to do %
 }%
}
% === End ot titlesec patch

\newcommand{\singlepagecolor}{%
  \afterpage{\nopagecolor} % Reset the color after the current page
  \pagecolor{kth-lightblue} % Set color for this page
}

\ifxeorlua

  \RequirePackage{microtype}
  \RequirePackage{mathtools}
  \RequirePackage{unicode-math}

  \defaultfontfeatures{Ligatures={TeX}} % This enables TeX style ligatures such as ---, '', ``, and so on

  \ifgfivepaper
      \def\fontscale{0.8}
  \else
      \def\fontscale{1}
  \fi

  \setmonofont{Fira Code}[
    Contextuals=Alternate,  % Activate the calt feature
    Scale = 0.8
  ]

  \setmathfont[Scale=0.8]{latinmodern-math.otf}

  \setmainfont[
      %Path = fonts/,
      BoldFont={Georgia Bold},
      ItalicFont={Georgia Italic},
      Scale = \fontscale
  ]{Georgia}  %% Times like font

  % Set Figtree fonts for headings and sans-serif text
  \setsansfont[
    Path = fonts/figtree/fonts/ttf/,
    BoldFont = {Figtree-SemiBold}, % Use Semibold font for sections
    UprightFont = {Figtree-Regular}, % Use Regular font for normal sans-serif text
    Scale = \fontscale
  ]{Figtree}

  % Customize chapter heading style using titlesec (Figtree Medium, 24pt)
  \newfontface\chapterfont[
    Path = fonts/figtree/fonts/ttf/,
    UprightFont = {Figtree-Medium},
    Scale = \fontscale
  ]{Figtree-Medium}
    
  \newfontface\titlefont[
    Path = fonts/figtree/fonts/ttf/,
    BoldFont = {Figtree-SemiBold},
    UprightFont = {Figtree-Medium},
    Scale = 1.0
  ]{Figtree-Medium}

  \newfontface\subtitlefont[
    Path = fonts/figtree/fonts/ttf/,
    BoldFont = {Figtree-Medium},
    UprightFont = {Figtree-Light},
    Scale = 1.0
  ]{Figtree-Light}

  \newfontface\firstpagetitlefont[
    Path = fonts/figtree/fonts/ttf/,
    BoldFont = {Figtree-Bold},
    UprightFont = {Figtree-SemiBold},
    Scale = 1.0
  ]{Figtree-SemiBold}

\else
  \PackageError{
      {kthphdthesis} This documentclass requires XeLaTeX.
  }{
      You are using a different engine. Please recompile with XeLaTeX.
  }
\fi

\pagestyle{fancy}
\fancyhf{}
% Set up the header and footer
\fancyhead{}
\fancyhead[RO]{\sffamily\small\leftmark}
\fancyhead[LE]{\sffamily\small\leftmark}
\fancyfoot[LE,RO]{\sffamily\small\thepage} % Left for even pages, right for odd pages
\renewcommand{\headrulewidth}{0pt}

\fancypagestyle{plain}{%
  \fancyhf{}
  \fancyfoot[LE,RO]{\sffamily\small\thepage} % Left for even pages, right for odd pages
}

% Add 5% extra linespacing
\ifgfivepaper
  \linespread{0.8}
\else
  \linespread{1.0}
\fi

% Set the proper format for the headers

\newcommand{\marginsecnumber}[1]{%
  \makebox[0pt][r]{#1\hspace{0.8cm}}%
}


\titleformat{\section}
  {\sffamily\fontsize{13pt}{13pt}\selectfont\bfseries} % Figtree Semibold, 13pt
  {\thesection}{1em}{}

\titleformat{\subsection}
  {\sffamily\fontsize{12pt}{12pt}\selectfont\bfseries} % Figtree Semibold, 13pt
  {\thesubsection}{1em}{}

\titleformat{\subsubsection}
  {\normalfont\sffamily}
  {\thesubsubsection}{1em}{}

% TODO Check format
\titleformat{\paragraph}[runin]
  {\sffamily\fontsize{11pt}{11pt}\selectfont\bfseries}
  {}
  {0pt}
  {}

\titleformat{\subparagraph}[runin]
  {\bfseries}
  {}
  {0pt}
  {}

\RequirePackage[titles]{tocloft}

%% Aesthetic spacing redefines that look nicer to me than the defaults.

\setlength{\cftbeforechapskip}{2ex}
\setlength{\cftbeforesecskip}{0.5ex}

% Define styles for headers and ToC

%% PART

\titleformat{\part}
  {\sffamily\fontsize{36pt}{36pt}\selectfont\bfseries\color{kth-blue}}
  {}{0em}{}

\renewcommand{\cftpartfont}{\normalfont\sffamily\bfseries\large}
\renewcommand{\cftpartpagefont}{\normalfont\sffamily\bfseries}
\renewcommand{\cftpartleader}{\hfill}

%% CHAPTER

\titleformat{\chapter}
  {\chapterfont\fontsize{24pt}{24pt}\selectfont\mdseries} % Figtree Medium, exact 24pt
  {\marginsecnumber\thechapter}{0em}{}

\renewcommand{\cftchapfont}{\normalfont\sffamily\bfseries}
\renewcommand{\cftchappagefont}{\normalfont\sffamily}
\renewcommand{\cftchapleader}{\normalfont\sffamily\cftdotfill{\cftsecdotsep}}

%% SECTION

\renewcommand{\cftsecfont}{%
  \normalfont\sffamily
}

\renewcommand{\cftsecpagefont}{\normalfont\sffamily}
\renewcommand{\cftsecleader}{\normalfont\sffamily\cftdotfill{\cftsecdotsep}}

%% SUBSECTION

\renewcommand{\cftsubsecfont}{%
  \normalfont\sffamily
}

\renewcommand{\cftsubsecpagefont}{\normalfont\sffamily}
\renewcommand{\cftsubsecleader}{\normalfont\sffamily\cftdotfill{\cftsecdotsep}}

%% FIGURE

\renewcommand{\cftfigfont}{%
  \normalfont\sffamily
}

\renewcommand{\cftfigpagefont}{\normalfont\sffamily}
\renewcommand{\cftfigleader}{\normalfont\sffamily\cftdotfill{\cftsecdotsep}}

%% TABLE

\renewcommand{\cfttabfont}{%
  \normalfont\sffamily
}

\renewcommand{\cfttabpagefont}{\normalfont\sffamily}
\renewcommand{\cfttableader}{\normalfont\sffamily\cftdotfill{\cftsecdotsep}}
%\renewcommand{\cftdot}{\ensuremath{\cdot}}
\setcounter{tocdepth}{1}

%\renewcommand{\cftloftitlefont}{\hfill\normalfont\sffamily}
%\renewcommand{\cftafterloftitle}{\hfill}
% change appearance of figure number
%\renewcommand{\cftfigpresnum}{Figura } % put this before the number
%\renewcommand{\cftfigaftersnum}{ ---}

% Magic numbers here
\setlength{\baselineskip}{13.75pt plus 1pt minus 1pt}

\titlespacing*{\chapter}{0pt}{0mm}{16pt plus 2pt minus 2pt}
\titlespacing\chapter{0pt}{50mm}{16pt plus 2pt minus 2pt}

\titlespacing\section{0pt}{13pt plus 2pt minus 2pt}{13pt plus 2pt minus 2pt}

\renewenvironment{abstract}{%
  \chapter*{\abstractname}%
  \addcontentsline{toc}{chapter}{\abstractname}%
}{}

% Subtitle
\let\@subtitle\@empty
\newcommand{\subtitle}[1]{\def\@subtitle{#1}}

\let\@programme\@empty
\newcommand{\programme}[1]{\def\@programme{#1}}

%\defence{Degree of Doctor of Philosophy}{Monday, the 21st October 2025, at 09:00}{Sal-C, Kistagången 16, Stockholm}

\newcommand{\defence}[3]{\def\@degree{#1}\def\@defencedate{#2}\def\@defenceplace{#3}}

% ISBN and TRITA 
\newcommand{\isbn}[1]{\def\@isbn{#1}}
\newcommand{\trita}[1]{\gdef\@trita{#1}}

% FRONT PAGE (Not for printing)
\newcommand{\frontpage}{  
  \ifgfivepaper
    \newgeometry{top=12mm,bottom=30mm,left=18mm,right=18mm}
  \else
    \newgeometry{top=12mm,bottom=30mm,left=22mm,right=22mm}
  \fi
  \thispagestyle{empty}
  \begin{center}
  \includegraphics[width=0.2\textwidth]{figures/KTH_logo_CMYK_bla.eps}

  \vspace*{1cm}

  \sffamily\color{kth-navy}
  Doctoral Thesis in \@programme
  
  \vspace*{0.5cm}

  {%
    \noindent\firstpagetitlefont\bfseries\fontsize{24pt}{33.6pt}\selectfont\@title \par%
  }
  \ifx\@subtitle\@empty\relax
  \else
      \vspace{1ex}
      \noindent\subtitlefont\fontsize{14pt}{15.68pt}\selectfont \@subtitle \par
  \fi

  \vspace*{0.5cm}

  {%
  \titlefont\bfseries\fontsize{12pt}{12pt}\selectfont
  \expandafter\MakeUppercase\expandafter\@author \par
  }
  \vspace*{0.5cm}
  {
    \titlefont\fontsize{6.3pt}{6.3pt}\selectfont%
KTH ROYAL INSTITUTE OF TECHNOLOGY \par
  }

  \end{center}
  
  \AddToShipoutPicture*{%
    \put(0,0){
      \includegraphics[width=\paperwidth,height=\paperheight]{figures/Linjemonster_himmelsbla_CMYK_O_A-format_5mm_utfall_staende.eps}
    }
  }

  %\singlepagecolor
  \restoregeometry
}

% Command to print out the standardized title page
\renewcommand{\titlepage}{
  \ifgfivepaper
    \newgeometry{top=30mm,bottom=30mm,left=24mm,right=18mm}
  \else
    \newgeometry{top=36mm,bottom=30mm,left=43mm,right=22mm}
  \fi
  \thispagestyle{empty}

  \vspace*{25mm}

  \begin{flushleft}
    {%\linespread{1.0} % TODO WHY?
    \noindent\titlefont\fontsize{24pt}{26.88pt}\selectfont\bfseries \@title \par}
  \end{flushleft}

  \ifx\@subtitle\@empty\relax
  \else
      \vspace{1ex}
      \begin{flushleft}
        \noindent\subtitlefont\fontsize{14pt}{15.68pt}\selectfont \@subtitle \par
      \end{flushleft}
  \fi

  \vspace{8mm} % in G5

  \begin{flushleft}
    \titlefont\bfseries\fontsize{12pt}{12pt}\selectfont
    \expandafter\MakeUppercase\expandafter\@author \par
  \end{flushleft}

  \vspace{20mm} % TODO Make variable

  {
      \sffamily\fontsize{10pt}{12.5pt}\selectfont
      \begin{flushleft}
      Academic Dissertation which, with due permission of the KTH Royal Institute of
      Technology, is submitted for public defence for the \@degree{} on\@defencedate{} in \@defenceplace{}.
      \end{flushleft}
      \vfill
      \sffamily\fontsize{10pt}{15.625pt}\selectfont
      \begin{flushleft}
      Doctoral Thesis in \@programme\\
      KTH Royal Institute of Technology\\
      Stockholm, Sweden \the\year
      \end{flushleft}
  }
  \restoregeometry
  \clearpage
}

% TODO Make this work for a monograph as well.
\newcommand{\copyrightpage}[2][]{%
\thispagestyle{empty} % Remove page number

\noindent
\vspace*{\fill} % Fills the vertical space
\raggedright
\sffamily
\small

\ifx\@empty#1\@empty
    \def\@tempa{\@author}
\else
    \def\@tempa{#1}
\fi

\textcopyright{} \@tempa~{}

%All Rights Reserved. No part of this work may be reproduced in any form without the written permission of the copyright owner.

%Published articles have been reprinted with permission from the respective copyright holder.
% Example publisher copyright notice (IEEE)
\ifx\@empty#2\@empty%
\else%
#2
\fi

\vspace{5mm}
TRITA-\@trita\\
ISBN \@isbn

%Typeset in \LaTeX2e{} (\fmtversion).\\
Printed by Universitetsservice US-AB, Sweden \the\year{}%
\normalfont%
}

\newcommand{\frontmatter}{
  %\ifx\@kthcover\@empty\relax\else \includepdf[pages={1,{}}]{\@kthcover}\fi
  \pagenumbering{roman}
  \renewcommand{\thechapter}{\Roman{chapter}}  % For chapter numbering
  \setcounter{page}{1}
}

\newcommand{\mainmatter}{
  \cleardoublepage
  \pagenumbering{arabic}
  \renewcommand{\thechapter}{\arabic{chapter}}  % Reset to Arabic chapter numbers
  \setcounter{chapter}{0}  % Reset chapter counter to 0, so the next chapter starts at 1
  \setcounter{page}{1}
}

% \newcommand{\tailmatter}{
%   \ifx\@kthcover\@empty\relax\else
%   \cleardoublepage
%   %\includepdf[pages={{},2}]{\@kthcover}\fi
% }

%% Redefine abstract environments

\NewDocumentEnvironment{keywords}{m}{%
  \par\vspace{0.5\baselineskip}\noindent\textbf{%
    \iflanguage{swedish}{Nyckelord}{Keywords}%
  }\\
  #1\par%
}{}

\newenvironment{dedication}
  {
   \cleardoublepage        
   \thispagestyle{empty}
   \vspace*{\stretch{1}}
   \raggedleft     
   \normalfont\itshape
  }
  {\par 
   \vspace{\stretch{3}}
   \clearpage
  }

  \newcommand{\paper}[4]{
    \cleardoublepage
    \includepaper
    \cleardoublepage
    \ifgfivepaper
      \newgeometry{top=50mm,bottom=30mm,left=43mm,right=22mm}
    \else
      \newgeometry{top=50mm,bottom=30mm,left=50mm,right=35mm}
    \fi
    \thispagestyle{empty}
    \begin{Huge}
      \begin{flushleft}
        % TODO Make this an option, cost is ~130 SEK
        \color{kth-blue}\noindent\sffamily\bfseries Paper~\Alph{includedpaper} \par
      \end{flushleft}
    \end{Huge}
    \ifx\@subtitle\@empty\relax
    \else
    \begin{Large}
      \vspace{1ex}
      \begin{flushleft}
        \noindent\sffamily\bfseries #1
      \end{flushleft}
    \end{Large}
    \fi
    \vspace{.5\baselineskip}
    \begin{large}
      \begin{flushleft}
        \sffamily\MakeUppercase{#2}
      \end{flushleft}
    \end{large}
  
    \vspace{10mm}
  
    \begin{flushleft}
      \emph{Published in}\\
      #3
    \end{flushleft}
  
    \vfill
  
    \begin{flushleft}\small
      #4
    \end{flushleft}
  
    \restoregeometry
  }


  
% TODO Move
\newcounter{includedpaper}

\RequirePackage{tikz}


\usetikzlibrary{positioning,shapes.misc}

\tikzset{weird fill/.style={text=white,
        text height=19.2pt, %24pt
        text width=55mm,
        minimum width=73.6mm, minimum height=20mm,
        inner xsep=24pt, inner ysep=0pt, 
        append after command={
    \pgfextra
    \fill[sharp corners, fill=#1]%
    (\tikzlastnode.west)%
    [rounded corners=4pt] |- (\tikzlastnode.north)%
    [rounded corners=0pt] -| (\tikzlastnode.east)%
    [rounded corners=0pt] |- (\tikzlastnode.south)%
    [rounded corners=4pt] -| (\tikzlastnode.west);
    \endpgfextra}
}}

% TODO Make sure this is the correct width
\newcommand{\includepaper}{
\refstepcounter{includedpaper}
\newpage
\thispagestyle{empty}
\begin{tikzpicture}[remember picture, overlay]
    \node [ shift={(-36.5mm, -10mm - 30 mm * \value{includedpaper} )}, % 2.5mm
            weird fill=kth-blue, anchor=mid, text depth=2pt, text height=14pt] at (current page.north east)%
            {\normalfont\sffamily\bfseries\fontsize{24pt}{20pt}\selectfont{}Paper~\Alph{includedpaper}};
\end{tikzpicture}
\newpage
}

\newcounter{MyContributions}

\endinput

