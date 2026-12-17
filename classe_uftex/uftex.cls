\def\filename{uftex.dtx}
%  X.0.0 - novas funções
%  0.X.0 - melhorias e / ou evoluções
%  0.0.X - correção de bugs
\def\fileversion{v2.4.0}
\def\filedate{2026/12/11}
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass {uftex} %[\filedate\ \fileversion\ Classe personalizada para o curso de Ci\^encia da Computa\c{c}\~ao da UFT - CUP]

\def\@@ptsize{12pt}
\DeclareOption{10pt}{\def\@@ptsize{10pt}}
\DeclareOption{11pt}{\def\@@ptsize{11pt}}
\DeclareOption{12pt}{\def\@@ptsize{12pt}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions \relax
\LoadClass[oneside,\@@ptsize]{book}

% ------------------------------------------------------------------------------------------------------ %
% --------------- Pacotes
% ------------------------------------------------------------------------------------------------------ %
% --------------- A codificação de fonte T1 é uma codificação de 8 bits e utiliza fontes que têm 256 glifos
\RequirePackage[T1]{fontenc}
% --------------- Idioma da texto, a acentuação pode ser escrita normalmente
\RequirePackage[english,brazil]{babel}
% --------------- Codificação do arquivo
\RequirePackage[utf8]{inputenc}
% --------------- Usamos arquivos pdf/png como figuras
\RequirePackage{graphicx}
% --------------- Somar total de folhas
%\RequirePackage{zref}
\RequirePackage[savepos,totpages,titleref,dotfill,counter,user]{zref}
% --------------- Espaçamento flexível
\RequirePackage{setspace}
% --------------- Indentação do primeiro parágrafo
\RequirePackage{indentfirst}
% --------------- Acrescentamos a bibliografia/indice/conteudo no Table of Contents
\RequirePackage[nottoc, notlof,notlot]{tocbibind}

% --------------- Fonte Times New Roman (conforme Manual UFT 2022, seção 2.1)
\RequirePackage{mathptmx}
% --------------- Utilização de subfiguras
\RequirePackage{subfigure}
% --------------- Utilização das mais variadas fórmulas matemáticas
\RequirePackage{amsfonts,amsthm,amsopn,amssymb,latexsym}
% --------------- Para utilização e formatação de código fonte em diversas linguagens
% --------------- Courier para código-fonte (modelo UFT: Courier/Courier New, tamanho 10)
\RequirePackage{courier}
% --------------- Sublinhado com quebra de linha (seção quinária)
\RequirePackage[normalem]{ulem}
\RequirePackage{listings}
% Código-fonte é apresentado como Quadro, com legenda acima e numeração contínua
\renewcommand\lstlistingname{Quadro}
\renewcommand\lstlistlistingname{Lista de Quadros}
\lstset{ %
numberbychapter=false,
basicstyle=\ttfamily\fontsize{10}{12}\selectfont, % Courier 10 conforme modelo UFT
numbers=left,                   % where to put the line-numbers
numberstyle=\footnotesize,      % the size of the fonts that are used for the line-numbers
stepnumber=1,                   % the step between two line-numbers. If it's 1 each line will be numbered
numbersep=5pt,                  % how far the line-numbers are from the code
showspaces=false,               % show spaces adding particular underscores
showstringspaces=false,         % underline spaces within strings
frame=single,	                % adds a frame around the code
captionpos=t,                   % legenda acima (identificação do quadro)
breaklines=true,                % sets automatic line breaking
breakatwhitespace=false,        % sets if automatic breaks should only happen at whitespace
backgroundcolor=\color[rgb]{1.0,1.0,1.0}, % choose the background color.
rulecolor=\color[rgb]{0.8,0.8,0.8},
extendedchars=true,
xleftmargin=10pt,
xrightmargin=10pt
}  
% --------------- Margens
\RequirePackage[a4paper,top=3cm,bottom=2.0cm,left=3.0cm,right=2.cm]{geometry} 
% --------------- Links em preto
\RequirePackage[pdftex,unicode=true,plainpages=false,pdfpagelabels,pagebackref,colorlinks=true,citecolor=black,linkcolor=black,urlcolor=black,filecolor=black,bookmarksopen=true]{hyperref}
% --------------- Sem a lista "Citado na(s) página(s)" ao fim de cada referência (não existe no modelo UFT).
% O pagebackref continua carregado por compatibilidade com preâmbulos que redefinem \backref.
\renewcommand*{\backref}[1]{}
\renewcommand*{\backrefalt}[4]{}
% --------------- soluciona o problema com o hyperref e capitulos
%\RequirePackage[all]{hypcap}
% --------------- Estilo de referências bibliográficas
%\RequirePackage[numbers]{natbib}
% --------------- Garantir que dois ou mais blocos de texto ocupam o mesmo espaço horizontal na página.
\RequirePackage{eqparbox}
% --------------- Este pacote exporta algumas macros a partir do kernel LATEX em um namespace separado e torna disponível para outros formatos, como TEX.
\RequirePackage{ltxcmds}
% --------------- Utilização de comandos básicos como \ifthenelse
\RequirePackage{ifthen}
% --------------- Este pacote pode desativar toda a hifenização ou ativar a hifenização de fontes não-alfabéticos ou monoespaçadas.
\RequirePackage{hyphenat}

% --------------- Estilização dos rótulos de capítulos e seções

\addto\captionsbrazil{% portugues-brasil
  %% ajusta nomes padroes do babel
  \renewcommand{\bibname}{REFER\^ENCIAS}
}

\RequirePackage[section]{placeins}
\RequirePackage[subfigure,titles]{tocloft}

\RequirePackage{titlesec} 
\RequirePackage{chngcntr}
\counterwithout{equation}{chapter}
\counterwithout{figure}{chapter}
\counterwithout{table}{chapter}

\renewcommand{\cftfigpresnum}{Figura }
\renewcommand{\cftfignumwidth}{5em}
\renewcommand{\cftfigaftersnum}{     -- }

\renewcommand{\cfttabpresnum}{Tabela }
\renewcommand{\cfttabnumwidth}{5em}
\renewcommand{\cfttabaftersnum}{     -- }

\titleformat{\section}
{\normalsize\bfseries}{\thesection}{1em}{}
\titleformat{\subsection}
{\normalsize}{\thesubsection}{1em}{}
% Correspondência dos níveis (NBR 6024): chapter = primária (1),
% section = secundária (1.1), subsection = terciária (1.1.1),
% subsubsection = quaternária (1.1.1.1), paragraph = quinária (1.1.1.1.1)
% Seção quaternária: minúsculo itálico (Manual UFT 2022, sec. 4; sumário do modelo)
\titleformat{\subsubsection}
{\normalsize\itshape}{\thesubsubsection}{1em}{}
% Seção quinária: minúsculo sublinhado (Manual UFT 2022, sec. 4)
\titleformat{\paragraph}[hang]
{\normalsize}{\theparagraph}{1em}{\uline}
\titlespacing*{\paragraph}{0pt}{3.25ex plus 1ex minus .2ex}{1.5ex plus .2ex}

% Numeração até a quinária e sumário até a quaternária
\setcounter{secnumdepth}{4}
\setcounter{tocdepth}{3}

% Defining how is typeset the \chapter
% Título de capítulo: número + título, negrito, caixa alta, alinhado à esquerda.
% (a versão anterior usava \textwidth-4ex-1ex sem o pacote calc e imprimia
%  "-4ex-1ex" no título; agora usa \dimexpr)
\def\@makechapterhead#1{%
  {\normalfont\bfseries\noindent
   \ifnum\c@secnumdepth>\m@ne\if@mainmatter
     \makebox[4ex][l]{\thechapter}%
   \fi\fi
   \parbox[t]{\dimexpr\textwidth-4ex\relax}{%
     \interlinepenalty\@M\raggedright\MakeUppercase{#1}}\par}%
  \vspace{24pt}%
}

% Defining how is typeset the \chapter*
\def\@makeschapterhead#1{%
  \vspace*{0pt}\par
  {\centering\normalfont
   \MakeUppercase{\bf #1}
    \par}%
  \vspace{45pt}%
  \par%
}

   \def\l@chapter#1#2{\pagebreak[3]
       \vskip 0.0em plus 0pt
   \@tempdima 1.75cm    
\begingroup
     \parindent \z@ \rightskip \@pnumwidth
     \parfillskip -\@pnumwidth
     \bfseries
     \leavevmode     
    \uppercase{#1}\hfil \cftdotfill{\cftdotsep} \hbox to\@pnumwidth{\hss #2}\medskip\par
 \endgroup}
			
      \def\l@section#1#2{\pagebreak[3]
       \vskip 0.0em plus 0pt 
       \@tempdima 1.75cm     
       \begingroup
         \parindent \z@ \rightskip \@pnumwidth
         \parfillskip -\@pnumwidth
        \normalsize\bfseries   
         \leavevmode         
         #1\hfil \cftdotfill{\cftdotsep} \hbox to\@pnumwidth{\hss #2}\medskip\par
       \endgroup}
	
	\def\l@subsection#1#2{\pagebreak[3]
       \vskip -0.2em plus -1pt
       \@tempdima 1.75cm      
       \begingroup
         \parindent \z@ \rightskip \@pnumwidth
         \parfillskip -\@pnumwidth
         \normalsize%\bfseries\itshape     
         \leavevmode        
         #1\hfil \cftdotfill{\cftdotsep} \hbox to\@pnumwidth{\hss #2}\medskip\par
       \endgroup}
	
      \def\l@subsubsection#1#2{\pagebreak[3]
       \vskip -0.2em plus -1pt 
       \@tempdima 1.75cm      
       \begingroup
        \parindent \z@ \rightskip \@pnumwidth
         \parfillskip -\@pnumwidth
          \normalsize\itshape
         \leavevmode
         #1\hfil \cftdotfill{\cftdotsep} \hbox to\@pnumwidth{\hss #2}\medskip\par
       \endgroup}



% --------------- Referências: espaço simples, alinhadas à esquerda, uma linha em branco entre elas
\g@addto@macro\@openbib@code{%
  \setlength{\itemsep}{12pt}\setlength{\parsep}{0pt}}
\AddToHook{env/thebibliography/begin}{\setstretch{1.0}\raggedright}

% --------------- Formatação das captions de figuras e tabelas
\RequirePackage[labelsep=endash,singlelinecheck=false,justification=centering]{caption}
% ------------------------------------------------------------------------------------------------------ %
% --------------- Redefinição de comandos e criação de comandos básicos para documento
% ------------------------------------------------------------------------------------------------------ %
\renewenvironment{quote}
               {\list{}{\itemindent    \listparindent
                        \leftmargin=4cm%  whatever you need
                        \topsep=10pt%%%%%  whatever you need
                        \parsep        \z@ \@plus\p@}%
                        \item\relax\setstretch{1.0}\fontsize{10pt}{12pt}\selectfont\ignorespaces}
               {\endlist}
% (\setstretch precisa vir antes de \fontsize: ele chama \@currsize e
%  devolvia a fonte para 12 pt, anulando o tamanho reduzido da citação)
% ------------------------------------------------------------------------------------------------------ %
% Fonte abaixo de figuras, tabelas e quadros (tamanho 10, centralizada)
% Uso: \fonte{Adaptado de Autor (2020)}
\newcommand\fonte[1]{%
  \par\vspace{2pt}%
  {\centering\setstretch{1.0}\fontsize{10pt}{12pt}\selectfont Fonte: #1\par}}
% ------------------------------------------------------------------------------------------------------ %
% Apêndices e anexos
% Uso: \appendix (ou \apendices) e depois \chapter{Título} para cada apêndice;
%      \anexos e depois \chapter{Título} para cada anexo.
% Gera, na primeira página do grupo, o título "APÊNDICES"/"ANEXOS" centralizado
% em negrito e, para cada item, "APÊNDICE A -- TÍTULO" (idem no sumário).
\newcommand\apendicesname{Ap\^endices}
\newcommand\anexosname{Anexos}
\newcommand\apendicename{Ap\^endice}
\newcommand\anexoname{Anexo}
\newif\if@uft@firstannex
\def\uft@annex@setup#1#2{%
  \if@openright\cleardoublepage\else\clearpage\fi
  \@mainmattertrue
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\thechapter{\@Alph\c@chapter}%
  \gdef\@chapapp{#2}%
  \gdef\uft@annex@group{#1}%
  \global\@uft@firstannextrue
  \global\let\chapter\uft@annex@chapter}
\renewcommand\appendix{\uft@annex@setup{\apendicesname}{\apendicename}}
\newcommand\apendices{\appendix}
\newcommand\anexos{\uft@annex@setup{\anexosname}{\anexoname}}
\newcommand\uft@annex@chapter{%
  \if@uft@firstannex
    \global\@uft@firstannexfalse
  \else
    \if@openright\cleardoublepage\else\clearpage\fi
  \fi
  \thispagestyle{plain}%
  \global\@topnum\z@
  \secdef\uft@annex@\uft@annex@s}
\def\uft@annex@[#1]#2{%
  \ifx\uft@annex@group\@empty\else
    \phantomsection
    \addcontentsline{toc}{chapter}{\uft@annex@group}%
    {\centering\normalfont\bfseries\MakeUppercase{\uft@annex@group}\par}%
    \vspace{24pt}%
    \global\let\uft@annex@group\@empty
  \fi
  \refstepcounter{chapter}%
  \addcontentsline{toc}{chapter}{\@chapapp\ \thechapter\ -- #1}%
  \chaptermark{#1}%
  {\normalfont\noindent\interlinepenalty\@M\raggedright
   \MakeUppercase{\@chapapp\ \thechapter\ -- #2}\par}%
  \vspace{24pt}%
  \@afterheading}
\def\uft@annex@s#1{\@makeschapterhead{#1}\@afterheading}
\let\uft@annex@group\@empty
% ------------------------------------------------------------------------------------------------------ %
\DeclareOption{tcc}{%
  \newcommand{\@degree}{B.el.}
  \newcommand{\@projecttype}{Pré-Projeto}
  \newcommand{\@degreename}{Bacharelado}
  \newcommand{\local@degname}{Bacharel}
  \newcommand{\foreign@degname}{Bachelor}
  \newcommand\local@doctype{Trabalho de Conclusão de Curso}
  \newcommand\foreign@doctype{Bachelor Thesis}
}
\DeclareOption{tcc1}{%
  \newcommand{\@degree}{B.el.}
  \newcommand{\@projecttype}{Pré-Projeto}
  \newcommand{\@degreename}{Bacharelado}
  \newcommand{\local@degname}{Bacharel}
  \newcommand{\foreign@degname}{Bachelor}
  \newcommand\local@doctype{Trabalho de Conclusão de Curso I}
  \newcommand\foreign@doctype{Bachelor Thesis}
}
\DeclareOption{tcc2}{%
  \newcommand{\@degree}{B.el.}
  \newcommand{\@projecttype}{Plano de Trabalho}
  \newcommand{\@degreename}{Bacharelado}
  \newcommand{\local@degname}{Bacharel}
  \newcommand{\foreign@degname}{Bachelor}
  \newcommand\local@doctype{Trabalho de Conclusão de Curso II}
  \newcommand\foreign@doctype{Bachelor Thesis}
}

\newcommand\department[1]{%
  \ifthenelse{\equal{#1}{EC}}
    {\global\def\local@deptname{Engenharia Civil}
     \global\def\foreign@deptname{Civil Engineering}}{}
  \ifthenelse{\equal{#1}{EE}}
    {\global\def\local@deptname{Engenharia El{\' e}trica}
     \global\def\foreign@deptname{Electrical Engineering}}{}
  \ifthenelse{\equal{#1}{EA}}
    {\global\def\local@deptname{Engenharia Ambiental}
     \global\def\foreign@deptname{Production Engineering}}{}
  \ifthenelse{\equal{#1}{CC}}
    {\global\def\local@deptname{Ci{\^ e}ncia da Computa{\c c}{\~ a}o}
     \global\def\foreign@deptname{Computer Science}}{}
  \ifthenelse{\equal{#1}{LC}}
    {\global\def\local@deptname{Licenciatura em Computa{\c c}{\~ a}o}
     \global\def\foreign@deptname{Degree in Computing}}{}
  \ifthenelse{\equal{#1}{AL}}
    {\global\def\local@deptname{Engenharia de Alimentos}
     \global\def\foreign@deptname{Food Engineering}}{}
  \ifthenelse{\equal{#1}{SAD}}
    {\global\def\local@deptname{Sistemas de Apoio à Decisão}
     \global\def\foreign@deptname{Decision Support Systems}}{}
  \ifthenelse{\equal{#1}{CD}}
    {\global\def\local@deptname{Ciência de Dados}
     \global\def\foreign@deptname{Data Science}}{}
  \ifthenelse{\equal{#1}{GGTI}}
    {\global\def\local@deptname{Gestão e Governança de Tecnologia da Informação}
     \global\def\foreign@deptname{Information Technology Management and Governance}}{}
  \ifthenelse{\equal{#1}{IA}}
    {\global\def\local@deptname{Inteligência Artificial}
     \global\def\foreign@deptname{Artificial Intelligence}}{}
  \ifthenelse{\equal{#1}{PPGGTD}}
	{\global\def\local@deptname{Governança e Transformação Digital}
	\global\def\foreign@deptname{Governance and Digital Transformation}}{}
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand\title[1]{%
  \global\def\local@title{#1}%
}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\foreigntitle[1]{%
  \global\def\foreign@title{#1}%
}
% ------------------------------------------------------------------------------------------------------ %
\newcount\@advisor\@advisor0
\newcommand\advisor[4]{%
  \global\@namedef{uftAdvisorTitle:\expandafter\the\@advisor}{#1}
  \global\@namedef{uftAdvisorName:\expandafter\the\@advisor}{#2}
  \global\@namedef{uftAdvisorSurname:\expandafter\the\@advisor}{#3}
  \global\@namedef{uftAdvisorDegree:\expandafter\the\@advisor}{#4}
  \global\advance\@advisor by 1
  \ifnum\@advisor>1
    \renewcommand\local@coadvisorstring{Coorientador}
    \renewcommand\foreign@advisorstring{Advisors}
  \fi
}
% ------------------------------------------------------------------------------------------------------ %
\newcount\@examiner\@examiner0
\newcommand\examiner[3]{%
  \global\@namedef{uftExaminer:\expandafter\the\@examiner}{#1\ #2\ #3}
  \global\advance\@examiner by 1
}
% ------------------------------------------------------------------------------------------------------ %
\newcount\@foreignkeyword\@foreignkeyword0
\newcommand\foreignkeyword[1]{%
  \global\@namedef{uftForeignkeyword:\expandafter\the\@foreignkeyword}{#1}
  \global\advance\@foreignkeyword by 1
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand\author[2]{%
  \global\def\@authname{#1}
  \global\def\@authsurn{#2}
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand\date[3]{%
  \day=#1
  \month=#2
  \year=#3
}
% ------------------------------------------------------------------------------------------------------ %
\newcount\@class\@class0
\newcommand\class[1]{%
  \global\def\local@class{#1}%
  \global\advance\@class by 1
}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\local@monthname{\ifcase\month\or
  Janeiro\or Fevereiro\or Mar{\c c}o\or Abril\or Maio\or Junho\or
  Julho\or Agosto\or Setembro\or Outubro\or Novembro\or Dezembro\fi}
\newcommand\foreign@monthname{\ifcase\month\or
  January\or February\or March\or April\or May\or June\or
  July\or August\or September\or October\or November\or December\fi}
\newcounter{keywords}
\newcommand\keyword[1]{%
  \global\@namedef{uftKeyword:\expandafter\the\c@keywords}{#1}
  \global\addtocounter{keywords}{1}
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand\frontmatter{%
  \cleardoublepage
  \@mainmatterfalse
  \let\oldplain\ps@plain
  \let\ps@plain\ps@empty
  \pagestyle{empty}
  \makefrontpage
  \pagebreak
  %\makepageapprove
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand*{\ps@plain}{%
  \let\@mkboth\@gobbletwo
  \let\@oddfoot\@empty
  \def\@oddhead{%
    \reset@font
    \hfil
    \thepage
  }%
  \let\@evenfoot\@empty
  \let\@evenhead\@oddhead
}
% Cópia do estilo plain, restaurada pelo \mainmatter (antes só existia
% se o documento chamasse \frontmatter)
\let\oldplain\ps@plain

\zref@newprop{chaptitle}{}
\zref@addprop{main}{chaptitle}

\newcommand*{\ChapterStart}[2]{%
  \cleardoublepage
  \def\current@chapid{#1}%
  \zref@setcurrent{chaptitle}{#2}%
  \zlabel{chap:#1}%
}

\renewcommand\mainmatter{%
  \cleardoublepage
  \@mainmattertrue
  \clearpage\thispagestyle{empty}
  \let\ps@plain\oldplain
  \pagestyle{plain}
  \pagenumbering{arabic}
\setcounter{page}{\number\numexpr\zref@extract{chap:first}{abspage}\relax}
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand\backmatter{%
  \if@openright
    \cleardoublepage
  \else
    \clearpage
  \fi}
% ------------------------------------------------------------------------------------------------------ %

% ------------------------------------------------------------------------------------------------------ %
\renewcommand\maketitle{%
  \ltx@ifpackageloaded{hyperref}{\uftex@hypersetup}{}%
 \begin{titlepage}
\begin{center}
\includegraphics[scale=.3]{../classe_uftex/logouft}\\
\setstretch{1}
% Instituição, câmpus e curso em 14 pt (modelo UFT)
{\fontsize{14pt}{17pt}\selectfont\MakeUppercase{\bf\frontcover@maintext}\par}
\end{center}
  %
  \begin{center}
  \vspace{4cm}
  \nohyphens{\MakeUppercase{\bf\@authname\ \@authsurn}}\par
  \vspace{4cm}
  \nohyphens{\bf\MakeUppercase\local@title}\par
  \vfill
  {\bf\frontpage@bottomtext}
  \end{center}

  \end{titlepage}
  \global\let\maketitle\relax%
  \global\let\and\relax}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\makefrontpage{%
  \begin{center}
  {\bf \@authname\ \@authsurn}\par
  \vfill
   \nohyphens{\bf \local@title}\par
  \end{center}
  \vfill
  \begin{flushright}
  \begin{minipage}{8.45cm}
  % Natureza do trabalho em 10 pt, espaço simples (modelo UFT)
  \setstretch{1}\fontsize{10pt}{12pt}\selectfont
  \frontpage@maintext
  \end{minipage}\par
 \end{flushright}
  \vfill
  {\bfseries\frontpage@bottomtext}}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\makepageapprove{%
  \begin{center}
   {\bf \@authname\ \@authsurn} \par
    \vfill
    \nohyphens{\bf \local@title}\par
  \end{center}
  \vfill
  \begin{flushright}
  \begin{minipage}{8.45cm}
  \setstretch{1}\fontsize{10pt}{12pt}\selectfont
  \approvepage@maintext
  \end{minipage}
 \end{flushright}
\vfill
\noindent Data de aprovação: \number\day\ / \number\month\ / \number\year\

\vspace{1cm}

\noindent Banca Examinadora
     \begin{center}
        \count1=0
        \@whilenum \count1<\@examiner \do {%
            \vskip26\p@
            \parbox{11cm}{\centering\setstretch{1}\rule{11cm}{.4pt}\\
              \csname uftExaminer:\the\count1 \endcsname}\par
            \advance\count1 by 1}
     \end{center}
}
% ------------------------------------------------------------------------------------------------------ %
% \makecatalog removido: a ficha catalografica deve ser gerada pelo sistema
% eletronico da UFT (https://sistemas.uft.edu.br/ficha/) e inserida como PDF.

    
% ------------------------------------------------------------------------------------------------------ %
\newcommand\uftex@hypersetup{%
\begingroup
  % changes to \toks@ and \count@ are kept local;
  % it's not necessary for them, but it is usually the case
  % for \count1, because the first ten counters are written
  % to the DVI file, thus you got lucky because of PDF output
  \toks@={}% in this special case not necessary
  \count@=0 %
  \@whilenum\count@<\value{keywords}\do{%
    % * a keyword separator is not necessary,
    %    if there is just one keyword
    % * \csname CoppeKeyword:\the\count@\endcsname must be expanded
    %    at least once, to get rid of the loop depended \count@
    \ifcase\count@ % same as \ifnum0=\count@
      \toks@=\expandafter{\csname uftKeyword:\the\count@\endcsname}%
    \else
      \toks@=\expandafter\expandafter\expandafter{%
        \expandafter\the\expandafter\toks@
        \expandafter;\expandafter\space
        \csname uftKeyword:\the\count@\endcsname
      }%
    \fi
    \advance\count@ by 1 %
  }%
  \edef\x{\endgroup
    \noexpand\hypersetup{%
      pdfkeywords={\the\toks@}%
    }%
  }%
\x
\hypersetup{%
  pdfauthor={\@authname\ \@authsurn},
  pdftitle={\local@title},
  pdfsubject={\local@doctype\ de \@degreename\ em \local@deptname\ da CUP/UFT},
  pdfcreator={LaTeX with UFTeX toolkit},
  breaklinks={true},
  raiselinks={true},
  pageanchor={true},
}}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\dedication[1]{
  \gdef\@dedic{#1}
    \cleardoublepage
    \thispagestyle{empty}
    \vspace*{\fill}
    \begin{flushright}
      \begin{minipage}{60mm}
        \raggedleft \normalsize\itshape \@dedic % itálico, à direita, base da página
      \end{minipage}
    \end{flushright}}
% ------------------------------------------------------------------------------------------------------ %
% Resumo: recuo 1,25 cm, espacamento simples conforme Manual UFT 2022, sec. 5.9
\newenvironment{abstract}{%
\cleardoublepage
\thispagestyle{empty}
\chapter*{Resumo}
\setlength{\parindent}{1.25cm}
\setstretch{1.0}%
}{\vspace{.5cm}

\count1=0
\noindent\nohyphens{{\bfseries Palavras-chave}: \@whilenum \count1<\value{keywords} \do {%
        \csname uftKeyword:\the\count1 \endcsname.
        \advance\count1 by 1
        \advance\count2 by 1}}\par}
% ------------------------------------------------------------------------------------------------------ %
% Abstract: recuo 1,25 cm, espacamento simples conforme Manual UFT 2022, sec. 5.10
\newenvironment{foreignabstract}{%
\cleardoublepage
\thispagestyle{empty}
\chapter*{Abstract}
\setlength{\parindent}{1.25cm}
\setstretch{1.0}%
}{\vspace{.5cm}

\noindent\nohyphens{{\bfseries Keywords}: 
\count1=0
    \@whilenum \count1<\@foreignkeyword \do{%
    \protect\csname uftForeignkeyword:\the\count1%
        \expandafter\endcsname .
    \advance\count1 by 1}}\par}
% ------------------------------------------------------------------------------------------------------ %
\newenvironment{acknowledgement}{%
\cleardoublepage
\thispagestyle{empty}
\chapter*{Agradecimentos}
}{\vspace*{\fill}}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\printlosymbols{%
\renewcommand\glossaryname{\listsymbolname}%
\@input@{\jobname.los}}
\def\makelosymbols{%
  \newwrite\@losfile
  \immediate\openout\@losfile=\jobname.syx
  \def\symbl{\@bsphack\begingroup
             \@sanitize
             \@wrlos}\typeout
  {Writing index of symbols file \jobname.syx}%
  \let\makelosymbols\@empty
}
\@onlypreamble\makelosymbols
\AtBeginDocument{%
\@ifpackageloaded{hyperref}{%
  \def\@wrlos#1#2{%
    \protected@write\@losfile{}%
      {\string\indexentry{[#1] #2|hyperpage}{\thepage}}%
    \endgroup
    \@esphack}}{%
  \def\@wrlos#1#2{%
    \protected@write\@losfile{}%
      {\string\indexentry{[#1] #2}{\thepage}}%
    \endgroup
    \@esphack}}}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\printloabbreviations{%
\renewcommand\glossaryname{\listabbreviationname}%
\@input@{\jobname.lab}}
\def\makeloabbreviations{%
  \newwrite\@labfile
  \immediate\openout\@labfile=\jobname.abx
  \def\abbrev{\@bsphack\begingroup
              \@sanitize
              \@wrlab}\typeout
  {Writing index of abbreviations file \jobname.abx}%
  \let\makeloabbreviations\@empty
}
\@onlypreamble\makeloabbreviations
\AtBeginDocument{%
\@ifpackageloaded{hyperref}{%
  \def\@wrlab#1#2{%
    \protected@write\@labfile{}%
      {\string\indexentry{[#1] #2|hyperpage}{\thepage}}%
    \endgroup
    \@esphack}}{%
  \def\@wrlab#1#2{%
    \protected@write\@labfile{}%
      {\string\indexentry{[#1] #2}{\arabic{page}}}%
    \endgroup
    \@esphack}}}
% ------------------------------------------------------------------------------------------------------ %
\newenvironment{theglossary}{%
  \if@twocolumn%
    \@restonecoltrue\onecolumn%
  \else%
    \@restonecolfalse%
  \fi%
  \@mkboth{\MakeUppercase\glossaryname}%
  {\MakeUppercase\glossaryname}%
  \chapter*{\glossaryname}%
  \list{}
  {\setlength{\listparindent}{0in}%
   \setlength{\labelwidth}{1.0in}%
   \setlength{\leftmargin}{1.5in}%
   \setlength{\labelsep}{0.5in}%
   \setlength{\itemindent}{0in}}%
   \sloppy}%
  {\if@restonecol\twocolumn\fi%
\endlist}
% ------------------------------------------------------------------------------------------------------ %
\renewenvironment{theindex}{%
  \if@twocolumn
    \@restonecolfalse
  \else
    \@restonecoltrue
  \fi
  \twocolumn[\@makeschapterhead{\indexname}]%
  \@mkboth{\MakeUppercase\indexname}%
  {\MakeUppercase\indexname}%
  \thispagestyle{plain}\parindent\z@
  \addcontentsline{toc}{chapter}{\indexname}
  \parskip\z@ \@plus .3\p@\relax
  \columnseprule \z@
  \columnsep 35\p@
  \let\item\@idxitem}
  {\if@restonecol\onecolumn\else\clearpage\fi}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\glossaryname{Glossary}
\newcommand\listabbreviationname{Lista de Abreviaturas e Siglas}
\newcommand\listsymbolname{Lista de S{\' i}mbolos}
\newcommand\local@advisorstring{Orientador}
\newcommand\local@coadvisorstring{Coorientador}
\newcommand\foreign@advisorstring{Advisor}
\newcommand\local@universityname{Universidade Federal do Tocantins}
\newcommand\local@deptstring{Curso}
\newcommand\foreign@deptstring{Course}
\newcommand\local@cityname{Palmas}
\newcommand\local@statename{TO}
\newcommand\local@countryname{Brasil}
% ------------------------------------------------------------------------------------------------------ %
\newcommand\frontcover@maintext{
     \sloppy\nohyphens{\local@universityname \par
        Câmpus Universitário de Palmas\par
     \local@deptstring\ de \local@deptname}
}

\newcommand\approvepage@maintext{
  \local@doctype\ apresentado à UFT -- \local@universityname\ -- Câmpus Universitário de \local@cityname , Curso de \local@deptname\ foi avaliado para a obtenção do título de \local@degname\ e aprovada em sua forma final pelo Orientador e pela Banca Examinadora.
}

% ------------------------------------------------------------------------------------------------------ %
\newcommand\frontpage@maintext{
  \sloppy\nohyphens{\local@doctype\ apresentado à \local@universityname\ para obten{\c c}{\~ a}o do t{\' i}tulo de \local@degname\ em \local@deptname .

 \vspace{.5cm}
  \nohyphens{%
    \count1=0
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
        \local@advisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \else
        \local@coadvisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \fi
    \advance\count1 by 1}
  } \par
}
}

% ------------------------------------------------------------------------------------------------------ %
\newcommand\frontpage@bottomtext{%
  \begin{center}
  {\local@cityname , \local@statename}\par
  {\number\year}
  \end{center}%
}
% ------------------------------------------------------------------------------------------------------ %
\newcount\@fields\@fields0
\newcommand\field[1]{%
  \global\@namedef{uftfields:\expandafter\the\@fields}{#1}
  \global\advance\@fields by 1
}
% ------------------------------------------------------------------------------------------------------ %
\renewcommand{\baselinestretch}{1.5}
\setlength{\parindent}{1.25cm}



% ------------------------------------------------------------------------------------------------------ %
% Inicio Lato Sensu
% ------------------------------------------------------------------------------------------------------ %
\DeclareOption{latosensu}{

  \newcommand{\@degree}{Esp.}
  \newcommand{\@projecttype}{Plano de Trabalho}
  \newcommand{\@degreename}{Especialização}
  \newcommand{\local@degname}{Especialista}
  \newcommand{\foreign@degname}{Specialist}
  \newcommand\local@doctype{Monografia}
  \newcommand\foreign@doctype{Monograph}
  \newcommand{\local@program}{Pós-Graduação \textit{Lato Sensu}}

\renewcommand\approvepage@maintext{
  \local@doctype\ apresentado à UFT -- \local@universityname\ -- Câmpus Universitário de \local@cityname , Curso de \local@program\ em \local@deptname\ foi avaliado como requisito parcial para a obtenção do certificado de \local@degname\ e aprovada em sua forma final pelo Orientador e pela Banca Examinadora.
}

\renewcommand\frontcover@maintext{
     \sloppy\nohyphens{\local@universityname \par
        Câmpus Universitário de Palmas\par
     \local@deptstring\ de \local@program\ em \local@deptname}
}

% ------------------------------------------------------------------------------------------------------ %
\renewcommand\frontpage@maintext{
  \sloppy\nohyphens{\local@doctype\ apresentado à \local@universityname\ como requisito parcial para obten{\c c}{\~ a}o do certificado de \local@degname\ em \local@deptname, sob a orienta\c{c}\~ao  do(a) Prof.(a) 
   \nohyphens{%
    \count1=0
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
        \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname . \par
    \fi
    \advance\count1 by 1}
  }

 \vspace{1.5cm}
  \nohyphens{%
    \count1=0
    \@whilenum \count1<\@advisor \do{%
    \ifcase\count1 % same as \ifnum0=\count1
        \local@advisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \else
        \local@coadvisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
        \csname uftAdvisorName:\the\count1 \endcsname \ 
        \csname uftAdvisorSurname:\the\count1 \endcsname \ \par
    \fi
    \advance\count1 by 1}
  } \par
}
}

}
% ------------------------------------------------------------------------------------------------------ %
% Fim Lato Sensu
% ------------------------------------------------------------------------------------------------------ %

% ------------------------------------------------------------------------------------------------------ %
% Inicio Qualificação de Mestrado
% ------------------------------------------------------------------------------------------------------ %
\DeclareOption{mscqualify}{
	
	\newcommand{\@degree}{MSc.}
	\newcommand{\@projecttype}{Projeto de Qualificação}
	\newcommand{\@degreename}{Mestrado}
	\newcommand{\local@degname}{Mestre}
	\newcommand{\foreign@degname}{Master of Science}
	\newcommand\local@doctype{Projeto de Qualificação}
	\newcommand\foreign@doctype{Qualify}
	\newcommand{\local@program}{Programa de Pós-Graduação}
	
%
	\renewcommand\frontpage@maintext{
		\sloppy\nohyphens{\local@doctype\ apresentado ao \local@program\ em \local@deptname\ da \local@universityname\ como requisito parcial para obten{\c c}{\~ a}o do  título de \local@degname\ em \local@deptname, sob a orienta\c{c}\~ao  do(a) Prof.(a) 
			\nohyphens{%
				\count1=0
				\@whilenum \count1<\@advisor \do{%
					\ifcase\count1 % same as \ifnum0=\count1
					\csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname . \par
					\fi
					\advance\count1 by 1}
			}
			
			\vspace{1.5cm}
			\nohyphens{%
				\count1=0
				\@whilenum \count1<\@advisor \do{%
					\ifcase\count1 % same as \ifnum0=\count1
					\local@advisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\else
					\local@coadvisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\fi
					\advance\count1 by 1}
			} \par
		}
	}
	\renewcommand\approvepage@maintext{
	\local@doctype\ apresentado ao programa de  \local@program\ em \local@deptname\ da UFT -- \local@universityname\ -- Câmpus Universitário de \local@cityname, para avaliação pela banca examinadora.
}

\renewcommand\frontcover@maintext{
	\sloppy\nohyphens{\local@universityname \par
		Câmpus Universitário de Palmas\par
		\local@program\ em \local@deptname}
}

% ------------------------------------------------------------------------------------------------------ 	
}
% ------------------------------------------------------------------------------------------------------ %
% Fim Msc Qualificação
% ------------------------------------------------------------------------------------------------------ %

% ------------------------------------------------------------------------------------------------------ %
% Inicio Qualificação de Doutorado
% ------------------------------------------------------------------------------------------------------ %
\DeclareOption{dscqualify}{
	
	\newcommand{\@degree}{DSc.}
	\newcommand{\@projecttype}{Projeto de Qualificação}
	\newcommand{\@degreename}{Doutorado}
	\newcommand{\local@degname}{Doutor}
	\newcommand{\foreign@degname}{Doctor of Science}
	\newcommand\local@doctype{Projeto de Qualificação}
	\newcommand\foreign@doctype{Qualify}
	\newcommand{\local@program}{Programa de Pós-Graduação}
	
	%
	\renewcommand\frontpage@maintext{
		\sloppy\nohyphens{\local@doctype\ apresentado ao \local@program\ em \local@deptname\ da \local@universityname\ como requisito parcial para obten{\c c}{\~ a}o do  título de \local@degname\ em \local@deptname, sob a orienta\c{c}\~ao  do(a) Prof.(a) 
			\nohyphens{%
				\count1=0
				\@whilenum \count1<\@advisor \do{%
					\ifcase\count1 % same as \ifnum0=\count1
					\csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname . \par
					\fi
					\advance\count1 by 1}
			}
			
			\vspace{1.5cm}
			\nohyphens{%
				\count1=0
				\@whilenum \count1<\@advisor \do{%
					\ifcase\count1 % same as \ifnum0=\count1
					\local@advisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\else
					\local@coadvisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\fi
					\advance\count1 by 1}
			} \par
		}
	}
	\renewcommand\approvepage@maintext{
		\local@doctype\ apresentado ao programa de  \local@program\ em \local@deptname\ da UFT -- \local@universityname\ -- Câmpus Universitário de \local@cityname, para avaliação pela banca examinadora.
	}
	
	\renewcommand\frontcover@maintext{
		\sloppy\nohyphens{\local@universityname \par
			Câmpus Universitário de Palmas\par
			\local@program\ em \local@deptname}
	}
	
	% ------------------------------------------------------------------------------------------------------ 	
}
% ------------------------------------------------------------------------------------------------------ %
% Fim Dsc Qualificação
% ------------------------------------------------------------------------------------------------------ %


% ------------------------------------------------------------------------------------------------------ %
% Inicio Msc Thesis
% ------------------------------------------------------------------------------------------------------ %
\DeclareOption{mscthesis}{
	
	\newcommand{\@degree}{MSc.}
	\newcommand{\@projecttype}{Dissertação}
	\newcommand{\@degreename}{Mestrado}
	\newcommand{\local@degname}{Mestre(a)}
	\newcommand{\foreign@degname}{Master of Science}
	\newcommand\local@doctype{Dissertação}
	\newcommand\foreign@doctype{Master Thesis}
	\newcommand{\local@program}{Programa de Pós-Graduação}
	
	%
	\renewcommand\frontpage@maintext{
		\sloppy\nohyphens{\local@doctype\ apresentada ao \local@program\ em \local@deptname\ da \local@universityname\ como requisito para obten{\c c}{\~ a}o do  título de \local@degname\ em \local@deptname.
			
			\vspace{1.5cm}
			\nohyphens{%
				\count1=0
				\@whilenum \count1<\@advisor \do{%
					\ifcase\count1 % same as \ifnum0=\count1
					\local@advisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\else
					\local@coadvisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\fi
					\advance\count1 by 1}
			} \par
		}
	}
	\renewcommand\approvepage@maintext{
		\local@doctype\ apresentada ao  \local@program\ em \local@deptname, foi avaliada para a obtenção do título de \local@degname\ em  \local@deptname\ e aprovada em sua forma final pelo Orientador e pela Banca Examinadora.
	}
	
	\renewcommand\frontcover@maintext{
		\sloppy\nohyphens{\local@universityname \par
			Câmpus Universitário de Palmas\par
			\local@program\ em \local@deptname}
	}
	
	% ------------------------------------------------------------------------------------------------------ 	
}
% ------------------------------------------------------------------------------------------------------ %
% Fim Msc Thesis
% ------------------------------------------------------------------------------------------------------ %

% ------------------------------------------------------------------------------------------------------ %
% Inicio Dsc Thesis
% ------------------------------------------------------------------------------------------------------ %
\DeclareOption{dscthesis}{
	
	\newcommand{\@degree}{DSc.}
	\newcommand{\@projecttype}{Tese}
	\newcommand{\@degreename}{Doutorado}
	\newcommand{\local@degname}{Doutor(a)}
	\newcommand{\foreign@degname}{Doctor of Science}
	\newcommand\local@doctype{Tese}
	\newcommand\foreign@doctype{PhD. Thesis}
	\newcommand{\local@program}{Programa de Pós-Graduação}
	
	%
	\renewcommand\frontpage@maintext{
		\sloppy\nohyphens{\local@doctype\ apresentada ao \local@program\ em \local@deptname\ da \local@universityname\ como requisito para obten{\c c}{\~ a}o do  título de \local@degname\ em \local@deptname.
			
			\vspace{1.5cm}
			\nohyphens{%
				\count1=0
				\@whilenum \count1<\@advisor \do{%
					\ifcase\count1 % same as \ifnum0=\count1
					\local@advisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\else
					\local@coadvisorstring : \csname uftAdvisorDegree:\the\count1 \endcsname \ 
					\csname uftAdvisorName:\the\count1 \endcsname \ 
					\csname uftAdvisorSurname:\the\count1 \endcsname \ \par
					\fi
					\advance\count1 by 1}
			} \par
		}
	}
	\renewcommand\approvepage@maintext{
		\local@doctype\ apresentada ao  \local@program\ em \local@deptname, foi avaliada para a obtenção do título de \local@degname\ em  \local@deptname\ e aprovada em sua forma final pelo Orientador e pela Banca Examinadora.
	}
	
	\renewcommand\frontcover@maintext{
		\sloppy\nohyphens{\local@universityname \par
			Câmpus Universitário de Palmas\par
			\local@program\ em \local@deptname}
	}
	
	% ------------------------------------------------------------------------------------------------------ 	
}
% ------------------------------------------------------------------------------------------------------ %
% Fim Dsc Thesis
% ------------------------------------------------------------------------------------------------------ %


\ProcessOptions\relax

\endinput