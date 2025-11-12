% ufsj.cls
% Classe LaTeX para trabalhos acadêmicos da UFSJ
% Baseado no Manual de Normalização 2025 da UFSJ
% Opções: tcc, dissertacao, tese
% A versão LaTeX desenvolvida por Ben Dêivide O. Batista
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ufsj}[2025/08/12 Classe LaTeX para trabalhos acadêmicos da UFSJ]

% Declaração das opções
\DeclareOption{tcc}{
	\def\@tipotrabalho{Trabalho de Conclusão de Curso}
	\def\@grau{Bacharel}
	\def\@ehtcc{sim}
}

\DeclareOption{tcc-licenciatura}{
	\def\@tipotrabalho{Trabalho de Conclusão de Curso}
	\def\@grau{Licenciado}
	\def\@ehtcc{sim}
}

\DeclareOption{dissertacao}{
	\def\@tipotrabalho{Dissertação}
	\def\@grau{Mestre}
	\def\@ehtcc{nao}
}

\DeclareOption{tese}{
	\def\@tipotrabalho{Tese}
	\def\@grau{Doutor}
	\def\@ehtcc{nao}
}

\ProcessOptions\relax

% Herda da classe memoir (mais flexível para trabalhos acadêmicos)
\LoadClass[12pt, a4paper, oneside]{memoir}


% ======================================================
% CONFIGURAÇÃO DO ÍNDICE REMISSIVO
% ======================================================

\RequirePackage{imakeidx}


% Comando para imprimir o índice remissivo
\newcommand{\imprimirindiceremissivo}{%
	\clearpage
	\pagestyle{empty}
	\printindex
}


% ======================================================
% CONFIGURAÇÃO DE GLOSSÁRIO E LISTA DE SIGLAS
% ======================================================

\RequirePackage[acronym, nonumberlist]{glossaries}
\RequirePackage{glossary-mcols} % Para colunas (opcional)

% Configurações do glossário
%%  Significado de alttree:
%     - alt = Alternative (Alternativo)
%     - tree = Tree (Árvore)
\setglossarystyle{alttree}
% Opcoes de estilo
\begin{comment}
% Lista simples (padrão)
\setglossarystyle{list}

% Lista em colunas
\setglossarystyle{mcolindex}

% Tabela
\setglossarystyle{altlist}

% Árvore detalhada
\setglossarystyle{tree}

% Dicionário clássico
\setglossarystyle{index}
\end{comment}

\glssetwidest{AAAAAAAAAAAA} % Largura máxima para alinhamento

% Comando para imprimir glossário
\newcommand{\imprimirglossario}{%
	% Glossário principal
	\printglossary[type=main, title={GLOSSÁRIO}]
	
	%Adicionando no sumário
	\addcontentsline{toc}{chapter}{GLOSSÁRIO}
}

% Comando para imprimir lista de siglas
\newcommand{\imprimirlistadesiglas}{%
	% Lista de siglas/acrônimos
	\printglossary[type=\acronymtype, title={LISTA DE ABREVIATURAS E SIGLAS}]
	%Adicionando no sumário
	\addcontentsline{toc}{chapter}{LISTA DE ABREVIATURAS E SIGLAS}
}

% Pacotes necessários
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[brazil]{babel}
\RequirePackage{times} % Fonte Times New Roman
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{graphicx}
\RequirePackage{float}
%\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{chngcntr}
\RequirePackage{lastpage}
\RequirePackage{hyperref}
\RequirePackage{url}
\RequirePackage{etoolbox}
\RequirePackage{xcolor}
\RequirePackage{setspace}
\RequirePackage{lipsum}
\RequirePackage{verbatim}


% Na classe .cls, após carregar babel, modificar o título do
% Índice remissivo por Índice
\addto\captionsbrazil{%
	\renewcommand{\indexname}{ÍNDICE}%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Referencias bibliograficas
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage[alf, abnt-emphasize=bf, abnt-etal-list=0, abnt-etal-text=it]{abntex2cite}


% Comando para imprimir as referências
% Para alterar o título (exemplo)
% Comando para imprimir as referências
\newcommand{\imprimirreferencias}[1]{%
	\clearpage
	\pagestyle{empty}
	%\postextualchapter{REFERÊNCIAS}
	\thispagestyle{empty}
	\bibliography{#1}
}

% com  pacote Babel funcionou!
% Alterando o titulo das referencias
	\addto\captionsbrazil{%
		\renewcommand{\bibname}{REFERÊNCIAS}%
	}
	
	





% Configurações gerais do documento
\setlrmarginsandblock{3cm}{2cm}{*}
\setulmarginsandblock{3cm}{2cm}{*}
\checkandfixthelayout

% Configurações de fonte e espaçamento
\renewcommand{\normalsize}{\fontsize{12}{18}\selectfont}
\OnehalfSpacing

% Configuração de parágrafos
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0pt}

% ======================================================
% CONFIGURAÇÃO DE TÍTULOS DE CAPÍTULOS E SEÇÕES
% ======================================================

\setsecnumdepth{subsubsection}

% --- Estilo dos títulos numerados (CAPÍTULOS e SEÇÕES) ---
\makechapterstyle{ufsj}{
	% Remove "Capítulo"
	\renewcommand{\printchaptername}{}%
	\renewcommand{\chapternamenum}{}%
	
	% Remove estilos automáticos do memoir
	\renewcommand{\chapternamenum}{}
	\renewcommand{\printchapternum}{}
	
	% Define novo formato horizontal: número + título na mesma linha
	\renewcommand{\printchaptertitle}[1]{%
		\noindent\normalfont\fontsize{12}{12}\selectfont\bfseries
		\thechapter\hspace{0.8em}\MakeUppercase{##1}\par
	}%
	
	% Espaçamento antes e depois do título
	\setlength{\beforechapskip}{-1ex}
	\setlength{\afterchapskip}{2ex}
}


% --- Seções não numeradas (ex: Resumo, Referências) ---
\makeatletter
\renewcommand{\@makeschapterhead}[1]{%
	\vspace*{0pt}%
	\begin{center}
		{\normalfont\fontsize{12}{12}\selectfont\bfseries\MakeUppercase{#1}\par}
	\end{center}
	\vspace{20pt}%
}
\makeatother

% Aplica o estilo criado
\chapterstyle{ufsj}


% --- Configuração do novo tipo de flutuante: QUADRO ---
\RequirePackage{float}
\RequirePackage{newfloat}
\RequirePackage{caption}
\RequirePackage{tocloft}


% Pacote newfloat
\DeclareFloatingEnvironment[
fileext=loq,
%listname={LISTA DE QUADROS},
name=Quadro,
placement=!htbp
]{quadro}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% configuracao dos titulo das figuras, tabelas e quadros
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Baseado na classe memoir
\captiondelim{--\ }  % ou ":"
%\captionnamefont{\bfseries}
%\captiontitlefont{\itshape}

% Baseado no pacote caption
%% --- Formatação da legenda dos quadros ---


%% Configuração de legendas de ilustrações
%\captionsetup[figure]{
%	font=small,
%	labelfont=,
%	justification=centering,
%	singlelinecheck=false
%}
%
%\captionsetup[table]{
%	font=small,
%	labelfont=,
%	justification=centering,
%	singlelinecheck=false
%}

% Comando para Fontes e Notas para tabelas
% Comando para fonte e notas de tabelas/figuras/quadros com espaçamento simples
\newcommand{\fonte}[1]{%
	\par\vspace{0.5ex}%
	\fontsize{10}{12}\selectfont
	\noindent Fonte: #1%
}

\newcommand{\nota}[1]{%
	\par\vspace{0.5ex}%
	\fontsize{10}{12}\selectfont
	\noindent Nota: #1%
} 


\makeatletter

% ======================================================
% CONFIGURAÇÃO DAS LISTAS (FIGURAS, TABELAS, QUADROS)
% ======================================================


% --- Configuração da LISTA DE FIGURAS ---
\renewcommand{\cftfigurepresnum}{\figurename\ } % "Figura " antes do número
\renewcommand{\cftfigureaftersnum}{\ --} % " --" depois do número
\setlength{\cftfigurenumwidth}{5.5em} % Espaço para "Figura X --"

% --- Configuração da LISTA DE TABELAS ---
\renewcommand{\cfttablepresnum}{\tablename\ } % "Tabela " antes do número
\renewcommand{\cfttableaftersnum}{\ --} % " --" depois do número  
\setlength{\cfttablenumwidth}{5.5em} % Espaço para "Tabela X --"

% --- CONFIGURAÇÃO PARA LISTA DE QUADROS ---
% Cria um novo estilo para quadros baseado no estilo de figuras
%\newlistentry[chapter]{quadro}{loq}{0}
%\renewcommand{\cftquadroname}{Quadro}
%\renewcommand{\cftquadropresnum}{\cftquadroname\ }
%\renewcommand{\cftquadroaftersnum}{\ --}
%\setlength{\cftquadronumwidth}{5em}





\renewcommand{\@tocrmarg}{2.55em}
\renewcommand{\@dotsep}{2}

\renewcommand{\listoffigures}{%
	\clearpage
	\pagestyle{empty}
	\chapter*{\centering LISTA DE ILUSTRAÇÕES}  % <-- DIRETO
	\thispagestyle{empty}
	\addcontentsline{toc}{chapter}{LISTA DE ILUSTRAÇÕES}
	\@starttoc{lof}
	\clearpage
}

\renewcommand{\listoftables}{%
	\clearpage
	\pagestyle{empty}
	\chapter*{\centering LISTA DE TABELAS}  % <-- DIRETO
	\thispagestyle{empty}
	\addcontentsline{toc}{chapter}{LISTA DE TABELAS}
	\@starttoc{lot}
	\clearpage
}

% --- Comando para gerar a lista de quadros ---
\newcommand{\listadequadros}{%
	\clearpage
	\pagestyle{empty}% sem número visível
	\chapter*{\centering LISTA DE QUADROS}%
	\thispagestyle{empty}% força ausência de número nesta página
	\addcontentsline{toc}{chapter}{LISTA DE QUADROS}%
	\@starttoc{loq}%
	\clearpage
}

% Define o comando para processar entradas de quadros
%\renewcommand*{\cftquadroname}{Quadro}
%\renewcommand*{\cftquadroaftersnum}{\space--\space}
%\renewcommand*{\l@quadro}[2]{%
%	\@dottedtocline{1}{1.5em}{3em}{\quadroname~#1}{#2}%
%}
\renewcommand*{\l@quadro}[2]{%
	\@dottedtocline{1}{1.5em}{3em}{%
		\quadroname~#1%
	}{#2}%
}

\renewcommand*{\l@quadro}[2]{%
	\begingroup
	\edef\@temp{%
		\noexpand\hyper@linkstart{link}{quadro.\thequadro}%
		\quadroname~#1%
		\noexpand\hyper@linkend%
	}%
	\@dottedtocline{1}{1.5em}{3em}{\@temp}{#2}%
	\endgroup
}

	
\renewcommand{\printtoctitle}[1]{%
	\begin{center}
		{\normalfont\fontsize{12}{12}\selectfont\bfseries\MakeUppercase{#1}\par}
	\end{center}
	\vspace{20pt}%
}

\renewcommand{\tableofcontents}{%
	\clearpage
	\thispagestyle{empty}% remove número da primeira página do sumário
	\pagestyle{empty}% remove numeração das páginas seguintes do sumário
	\printtoctitle{Sumário}%
	\@starttoc{toc}% imprime o conteúdo do sumário
	\cleardoublepage
	\pagestyle{plain}% volta a numeração normal
}

% --- Estilo das seções no corpo do texto ---
\setsecnumdepth{subsubsection}
\setsecheadstyle{\normalfont\fontsize{12}{12}\selectfont\bfseries\MakeUppercase}
\setsubsecheadstyle{\normalfont\fontsize{12}{12}\selectfont}
\setsubsubsecheadstyle{\normalfont\fontsize{12}{12}\selectfont}

% --- Estilo das entradas no sumário (TOC) ---
\RequirePackage{textcase}
\renewcommand{\cftchapterfont}{\normalfont\fontsize{12}{12}\selectfont\bfseries\MakeTextUppercase}
\renewcommand{\cftchapterpagefont}{\normalfont\fontsize{12}{12}\selectfont\bfseries}
\renewcommand{\cftsectionfont}{\normalfont\fontsize{12}{12}\selectfont\bfseries\MakeTextUppercase}
\renewcommand{\cftsectionpagefont}{\normalfont\fontsize{12}{12}\selectfont\bfseries}
\renewcommand{\cftsubsectionfont}{\normalfont\fontsize{12}{12}\selectfont}
\renewcommand{\cftsubsectionpagefont}{\normalfont\fontsize{12}{12}\selectfont}
\setlength{\cftchapternumwidth}{2em}
\setlength{\cftsectionnumwidth}{2.5em}
\setlength{\cftsubsectionnumwidth}{3em}






% Configuração do sumário
\maxtocdepth{subsubsection}

% Comandos para informações do trabalho
\newcommand{\curso}[1]{\def\@curso{#1}}
\newcommand{\autor}[1]{\def\@autor{#1}}
\newcommand{\titulo}[1]{\def\@titulo{#1}}
\newcommand{\subtitulo}[1]{\def\@subtitulo{#1}}
\newcommand{\local}[1]{\def\@local{#1}}
\newcommand{\data}[1]{\def\@data{#1}}
\newcommand{\datadeaprovacao}[1]{\def\@datadeaprovacao{#1}}
\newcommand{\orientador}[1]{\def\@orientador{#1}}
\newcommand{\afiliacaoorientador}[1]{\def\@afiliacaoorientador{#1}}
\newcommand{\coorientador}[1]{\def\@coorientador{#1}}
\newcommand{\afiliacaocoorientador}[1]{\def\@afiliacaocoorientador{#1}}
\newcommand{\areaConcentracao}[1]{\def\@areaConcentracao{#1}}
\newcommand{\instituicao}[1]{\def\@instituicao{#1}}
\newcommand{\departamento}[1]{\def\@departamento{#1}}
\newcommand{\examum}[1]{\def\@examum{#1}}
\newcommand{\afiliacaoexamum}[1]{\def\@afiliacaoexamum{#1}}
\newcommand{\examdois}[1]{\def\@examdois{#1}}
\newcommand{\afiliacaoexamdois}[1]{\def\@afiliacaoexamdois{#1}}
\newcommand{\examtres}[1]{\def\@examtres{#1}}
\newcommand{\afiliacaoexamtres}[1]{\def\@afiliacaoexamtres{#1}}
\newcommand{\textoepigrafe}[2][20cm]{%
	\def\@espacoepigrafe{#1}%
	\def\@textoepigrafe{#2}%
}
\newcommand{\textodedicatoria}[1]{%
	\def\@textodedicatoria{#1}%
}
\newcommand{\textoerrata}[1]{%
	\def\@textoerrata{#1}%
}
\newcommand{\textoagradecimentos}[1]{%
	\def\@textoagradecimentos{#1}%
}

\newcommand{\textosimbolos}[1]{%
	\def\@textosimbolos{#1}%
}




% Valores padrão
\curso{\textcolor{red}{Curso não definido!}}
\autor{\textcolor{red}{Autor não definido!}}
\titulo{\textcolor{red}{Título não definido!}}
\subtitulo{}
\local{Ouro Branco - MG}
\data{\the\year}
\datadeaprovacao{\textcolor{red}{Ainda não definida!}}
\orientador{\textcolor{red}{Orientador não definido!}}
\afiliacaoorientador{\textcolor{red}{Afiliação do Orientador(a) não definido(a)!}}
\coorientador{\textcolor{red}{Coorientador(a) não definido(a)!}}
\afiliacaocoorientador{\textcolor{red}{Afiliação do Coorientador(a) não definido(a)!}}
\areaConcentracao{\textcolor{red}{Área de concentração não definida!}}
\instituicao{Universidade Federal de São João del-Rei}
\departamento{Estatística, Física e Matemática (DEFIM)}
\examum{\textcolor{red}{Examinador(a) 1 não definido(a)!}}
\afiliacaoexamum{\textcolor{red}{Afiliação do Examinador(a) 1 não definido(a)!}}
\examdois{\textcolor{red}{Examinador(a) 2 não definido(a)!}}
\afiliacaoexamdois{\textcolor{red}{Afiliação do Examinador(a) 2 não definido(a)!}}
\examtres{\textcolor{red}{Examinador(a) 3 não definido(a)!}}
\afiliacaoexamtres{\textcolor{red}{Afiliação do Examinador(a) 3 não definido(a)!}}
\textoepigrafe{\textcolor{red}{Não foi inserido texto!}}
\textodedicatoria{\textcolor{red}{Não foi inserido texto!}}
\textoerrata{\textcolor{red}{Não foi inserido texto!}}


% Comando para capa
\newcommand{\capa}{
	\thispagestyle{empty}
	\begin{center}
		% Logomarca da instituição (comente se não tiver o arquivo)
		\includegraphics[width=0.2\textwidth]{dir_ufsj/logo-ufsj.png}
		
		\vspace*{1cm}
		
				\MakeUppercase{%
						\ifnum\pdfstrcmp{\@ehtcc}{sim}=0
						Curso de Graduação em%
						\else
						Programa de Pós-graduação em%
						\fi
						\ \@curso}
		
		\vspace{3cm}
		
		\MakeUppercase{\@autor}
		
		\vspace{4cm}
		
		
		
				\ifx\@subtitulo\empty
				   \textbf{\MakeUppercase{\@titulo}}
				\else
				   \textbf{\MakeUppercase{\@titulo: \@subtitulo}}
				\fi
		
		\vfill
		
		\MakeUppercase{\@local}
		\\
		\MakeUppercase{\@data}
	\end{center}
	\newpage
}

% Comando para folha de rosto
\newcommand{\folhaderosto}{
	\thispagestyle{empty}
	\begin{center}
		\MakeUppercase{\@autor}
		
		\vspace{5cm} % Reduzido para melhor equilíbrio visual
		
		% Titulo e subtítulo
		\ifx\@subtitulo\empty
		\textbf{\MakeUppercase{\@titulo}}
		\else
		\textbf{\MakeUppercase{\@titulo: \@subtitulo}}
		\fi
		
		\vspace{3cm}
		
		
		\noindent\hspace{8cm}% Recuo exato de 8cm da margem esquerda
		\begin{minipage}{8cm}
			\fontsize{10}{12}\selectfont
			\@tipotrabalho\ apresentad\ifnum\pdfstrcmp{\@ehtcc}{sim}=0
			o%
			\else
			a%
			\fi
			\ ao %
			\ifnum\pdfstrcmp{\@ehtcc}{sim}=0
			Curso de Graduação em %
			\else
			Programa de Pós-graduação em %
			\fi
			\@curso \ %
			da \@instituicao, como parte dos requisitos necessários para a 
			obtenção do título de \@grau \ em \@curso.
			
			\vspace{1cm}
			
			% Formatação dos orientadores
			\ifx\@coorientador\empty
			  Orientador: \@orientador
			\else
			  Orientador: \@orientador
			\\
			Coorientador: \@coorientador
			\fi
		\end{minipage}
		
		\vfill
		
		
		\MakeUppercase{\@local}
		\\
		\MakeUppercase{\@data}
	\end{center}
	\newpage
}

\newcommand{\folhadeaprovacao}{
	\thispagestyle{empty}
	\begin{center}
		\MakeUppercase{\@autor}
		
		\vspace{5cm} % Reduzido para melhor equilíbrio visual
		
		% Titulo e subtítulo
		\ifx\@subtitulo\empty
		\textbf{\MakeUppercase{\@titulo}}
		\else
		\textbf{\MakeUppercase{\@titulo: \@subtitulo}}
		\fi
		
		\vspace{3cm}
		
		
		\noindent\hspace{8cm}% Recuo exato de 8cm da margem esquerda
		\begin{minipage}{8cm}
			\fontsize{10}{12}\selectfont
			\@tipotrabalho\ apresentad\ifnum\pdfstrcmp{\@ehtcc}{sim}=0
			o%
			\else
			a%
			\fi
			\ ao %
			\ifnum\pdfstrcmp{\@ehtcc}{sim}=0
			Curso de Graduação em %
			\else
			Programa de Pós-graduação em %
			\fi
			\@curso \ %
			da \@instituicao, como parte dos requisitos necessários para a 
			obtenção do título de \@grau \ em \@curso.
			
			\vspace{1cm}
			
			% Formatação dos orientadores
			\ifx\@coorientador\empty
			Orientador: \@orientador
			\else
			Orientador: \@orientador
			\\
			Coorientador: \@coorientador
			\fi
		\end{minipage}
		
			\vspace{2cm}
			
			
			
			\noindent
			\begin{flushleft}
				
					\fontsize{12}{12}\selectfont
					\noindent Data de aprovação: \@datadeaprovacao\\
					
					\vspace*{1cm}
					\noindent {\bfseries Banca examinadora:}\\
                    \vspace*{0.5cm}
					\@orientador\ (\@afiliacaoorientador) \\
					\ifdefstring{\@coorientador}{}{}{
							\@coorientador\ (\@afiliacaocoorientador) \\
						}
					\@examum\ (\@afiliacaoexamum) \\
					\ifdefstring{\@examdois}{}{}{
						\@examdois\ (\@afiliacaoexamdois) \\
					}
					\ifdefstring{\@examtres}{}{}{
						\@examtres\ (\@afiliacaoexamtres) \\
					}
				\end{flushleft}
			
			\vfill
		
		

	\end{center}
	\newpage
}

% Comando para folha de epigrafe
\newcommand{\folhaepigrafe}{
	\thispagestyle{empty}
	\vspace*{\@espacoepigrafe}
	\noindent\hspace{8cm}% Recuo exato de 8cm da margem esquerda
	\begin{minipage}{8cm}
		\fontsize{10}{12}\selectfont
		\@textoepigrafe
	\end{minipage}
		

	\newpage
}

\newcommand{\folhadedicatoria}{%
	\clearpage
	\pagestyle{empty}% garante que não apareça numeração
	\pretextualchapter{Dedicatória}%
	\thispagestyle{empty}% força ausência do número nesta página
	\setlength{\parindent}{1.25cm}% recuo padrão
	\setlength{\parskip}{0pt}% sem espaço entre parágrafos
	%\SingleSpacing% espaçamento simples
	\@textodedicatoria
	
	\newpage
	
}

\newcommand{\folhaerrata}{%
	\clearpage
	\pagestyle{empty}% garante que não apareça numeração
	\pretextualchapter{Errata}%
	\thispagestyle{empty}% força ausência do número nesta página
	\setlength{\parindent}{1.25cm}% recuo padrão
	\setlength{\parskip}{0pt}% sem espaço entre parágrafos
	%\SingleSpacing% espaçamento simples
	\@textoerrata
	
	\newpage
	
}

\newcommand{\folhaagradecimento}{%
	\clearpage
	\pagestyle{empty}% garante que não apareça numeração
	\pretextualchapter{Agradecimentos}%
	\thispagestyle{empty}% força ausência do número nesta página
	\setlength{\parindent}{1.25cm}% recuo padrão
	\setlength{\parskip}{0pt}% sem espaço entre parágrafos
	%\SingleSpacing% espaçamento simples
	\@textoagradecimentos
	
	\newpage
	
}


\newcommand{\folhasimbolos}{%
	\clearpage
	\pagestyle{empty}% garante que não apareça numeração
	\pretextualchapter{Lista de símbolos}%
	\thispagestyle{empty}% força ausência do número nesta página
	\setlength{\parindent}{1.25cm}% recuo padrão
	\setlength{\parskip}{0pt}% sem espaço entre parágrafos
	%\SingleSpacing% espaçamento simples
	\@textosimbolos
	
	\newpage
	
}




\makeatother





% Configuração de páginas pré-textuais
\newcommand{\pretextual}{
	\pagestyle{empty}
	\pagenumbering{roman}
	\setcounter{page}{1}
}

% Configuração de páginas textuais
\newcommand{\textual}{
	\fontsize{12}{18}\selectfont
	\OnehalfSpacing
	\pagestyle{plain}
	\pagenumbering{arabic}
	\setcounter{page}{1}
}

% Comando para elementos pré-textuais sem numeração
\newcommand{\pretextualchapter}[1]{
	\chapter*{#1}
	\addcontentsline{toc}{chapter}{#1}
}

% Comando para elementos pós-textuais sem numeração
\newcommand{\postextualchapter}[1]{
	\chapter*{#1}
	\addcontentsline{toc}{chapter}{#1}
}

% Configuração de citações longas
\newenvironment{citacaolonga}
{\begin{quote}\fontsize{10}{12}\selectfont\leftskip=4cm\rightskip=0cm}
	{\end{quote}}



% Configuração de listas
\setlist[itemize]{leftmargin=*, topsep=0pt}
\setlist[enumerate]{leftmargin=*, topsep=0pt}

% Comando para alíneas
\newenvironment{alineas}
{\begin{itemize}[leftmargin=2cm]}
	{\end{itemize}}

% Comando para subalíneas
\newenvironment{subalineas}
{\begin{itemize}[leftmargin=3cm]}
	{\end{itemize}}





% Comando para resumo em português
\newcommand{\resumopt}[2]{%
	\clearpage
	\pagestyle{empty}% garante que não apareça numeração
	\pretextualchapter{Resumo}%
	\thispagestyle{empty}% força ausência do número nesta página
	\setlength{\parindent}{1.25cm}% recuo padrão
	\setlength{\parskip}{0pt}% sem espaço entre parágrafos
	\SingleSpacing% espaçamento simples
	\noindent#1
	
	\vspace{1cm}
	
	\noindent\textbf{Palavras-chave:} #2
	\clearpage
}



% Comando para resumo em inglês
\newcommand{\resumoen}[2]{%
	\clearpage
	\pagestyle{empty}% remove numeração
	\pretextualchapter{Abstract}%
	\thispagestyle{empty}% garante que a página do título "Abstract" não tenha número
	
	\SingleSpacing
	\setlength{\parindent}{1.25cm}% recuo padrão de parágrafo
	\setlength{\parskip}{0pt}% sem espaço extra entre parágrafos
	
	\noindent#1% corpo do abstract
	
	\vspace{1cm}
	
	\noindent\textbf{Keywords:} #2
	
	\clearpage
}


\makeatletter

% ======================================================
% CONFIGURAÇÃO DE APÊNDICES - ABNT
% ======================================================

\addto\captionsbrazil{%
	\renewcommand{\appendixname}{APÊNDICE}%
}

% Configuração CORRETA do memoir para apêndices
\renewcommand{\appendix}{%
	\par
	\setcounter{chapter}{0}%
	\setcounter{section}{0}%
	\gdef\@chapapp{\appendixname}%
	\gdef\thechapter{\@Alph\c@chapter}%
	% Configura formato específico para apêndices no sumário
	\addtocontents{toc}{%
		\protect\renewcommand{\protect\cftchapterpresnum}{\appendixname\ }%
		\protect\renewcommand{\protect\cftchapteraftersnum}{\ --\ }%
		\protect\setlength{\protect\cftchapternumwidth}{7em}%
		\protect\renewcommand{\protect\cftchapterfont}{\normalfont\fontsize{12}{12}\selectfont\bfseries}%
	}%
}

\makeatother

% Comando  para apêndice
\newcommand{\apendice}[1]{%
	\refstepcounter{chapter}%
	\addtocontents{toc}{%
		\protect\renewcommand{\protect\cftchapterpresnum}{\appendixname\ }%
		\protect\renewcommand{\protect\cftchapteraftersnum}{\ --\ }%
		\protect\setlength{\protect\cftchapternumwidth}{7em}%
	}%
	\chapter*{\appendixname~\thechapter~--~\MakeUppercase{#1}}%  % CORREÇÃO AQUI
	\addcontentsline{toc}{chapter}{\appendixname~\thechapter~--~\MakeTextUppercase{#1}}%
	\markboth{\appendixname~\thechapter~--~#1}{}%
}


% ======================================================
% CONFIGURAÇÃO COMPLETA DE ANEXOS
% ======================================================

\newcounter{anexo}
\setcounter{anexo}{0}
\renewcommand{\theanexo}{\Alph{anexo}}
\newcommand{\anexoname}{ANEXO}

% Comando para anexo com formatação consistente
\newcommand{\anexo}[1]{%
	\refstepcounter{anexo}%
	\chapter*{\anexoname~\theanexo~--~\MakeUppercase{#1}}%
	\addcontentsline{toc}{chapter}{\anexoname~\theanexo~--~\MakeTextUppercase{#1}}%
	\markboth{\anexoname~\theanexo~--~#1}{}%
}



% Configuração final do documento
\AtBeginDocument{
	\pretextual
}

\endinput