\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{appendix}[2023/07/02 Template for ecompanion]

\LoadClass[letterpaper,11pt]{article}

\RequirePackage{longtable}
\RequirePackage{amsmath,amssymb,amsthm,bm,fixdif,bbm}
\RequirePackage{algorithm,algorithmicx,algpseudocode}
\RequirePackage{csquotes}
\RequirePackage{xcolor,float, tikz,graphics,graphicx,caption}
\RequirePackage{tabularx}
\RequirePackage{pdflscape}
\RequirePackage[toc,page]{appendix}
\RequirePackage{booktabs}
% foot note in table
\RequirePackage{tablefootnote}
% 行距
\RequirePackage{setspace}
\doublespacing
% 页边距
\RequirePackage{geometry}
\geometry{top=1in,bottom=1in,left=1in,right=1in}
\RequirePackage{fancyhdr}
\fancypagestyle{plain}{%
	\fancyhf{} % 清空所有预设样式
	\fancyfoot[C]{\thepage{}/\pageref*{LastPage}} % 设置页脚中心位置
	\renewcommand{\headrulewidth}{0pt} % 页眉横线的宽度
	\renewcommand{\footrulewidth}{0pt}   % 页脚横线的宽度
}
\pagestyle{plain}
\RequirePackage{lastpage}

\RequirePackage[flushleft]{threeparttable}
\renewcommand{\arraystretch}{1.4}  % 普通表格的行高
% ===================== Font Setting ===================== %
% \RequirePackage{newtxtext} % text font
% \RequirePackage{newtxmath} % math font

% \RequirePackage{newpxtext} % text font
% \RequirePackage{newpxmath} % math font

% \RequirePackage{fourier}     % text font
% \RequirePackage{fouriernc}   % math font
% ======================================================== %

% 交叉引用
\RequirePackage{hyperref}
\RequirePackage[noabbrev]{cleveref}
\def\mycolor{blue}
\hypersetup{colorlinks=true,linkcolor=\mycolor,citecolor=\mycolor,urlcolor=\mycolor}
\newcommand{\mailto}[1]{\href{mailto:#1}{#1}}
\RequirePackage[style=apa, backend=biber, natbib=true]{biblatex}


\makeatletter
\def\@maketitle{%
	\setcounter{page}{1}
	\thispagestyle{empty}

	\begin{center}%
		\let \footnote \thanks
		{\Huge \@title \par}%
	\end{center}%
	\par
}
\makeatother

%%%%%% 清空编号, 编号从0开始 %%%%%%%
\setcounter{section}{0}
\setcounter{subsection}{0}
\counterwithin{equation}{section}
\counterwithin{table}{section}
\counterwithin{figure}{section}
\setcounter{equation}{0}
\setcounter{table}{0}
\setcounter{figure}{0}

\renewcommand{\thesection}{\Alph{section}}
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}}
\renewcommand{\theequation}{\thesection.\arabic{equation}}
\renewcommand{\thetable}{\thesection.\arabic{table}}
\renewcommand{\thefigure}{\thesection.\arabic{figure}}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
