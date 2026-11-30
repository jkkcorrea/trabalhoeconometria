# Gera envio_professor/Relatorio_Final_Econometria_SE614.docx a partir de artigo/ARTIGO_rascunho_v2.md,
# no modelo ABNT da UFPR (A4; margens 3/3/2/2 cm; Arial 12; entrelinha 1,5; recuo de 1,5 cm; legendas em 10 pt;
# cabeçalho com número de página em 10 pt à direita, a partir da Introdução; folha de rosto contada e não numerada).
# Requer pandoc. Uso (raiz do projeto): python3 _Trilha/ferramentas/gerar_docx_abnt.py
import re, zipfile, shutil, subprocess, os
ROOT = "/home/kleis/Área de trabalho/Econometria/trabalho econometria"
import tempfile
S = tempfile.mkdtemp(prefix="docx_abnt_")
REF_IN = os.path.join(S, "ref_default.docx")
REF = os.path.join(S, "ref_abnt.docx")
subprocess.run(["pandoc", "-o", REF_IN, "--print-default-data-file", "reference.docx"], check=True)
OUT = os.path.join(ROOT, "envio_professor", "Relatorio_Final_Econometria_SE614.docx")

ARIAL = '<w:rFonts w:ascii="Arial" w:hAnsi="Arial" w:eastAsia="Arial" w:cs="Arial"/>'
def rpr(sz=24, b=False, i=False):
    return f'<w:rPr>{ARIAL}{"<w:b/>" if b else ""}{"<w:i/>" if i else ""}<w:color w:val="000000"/><w:sz w:val="{sz}"/><w:szCs w:val="{sz}"/></w:rPr>'
def ppr(jc="both", line=360, before=0, after=0, first=0, left=0, keep=False):
    return (f'<w:pPr>{"<w:keepNext/>" if keep else ""}<w:spacing w:before="{before}" w:after="{after}" w:line="{line}" w:lineRule="auto"/>'
            f'<w:ind w:left="{left}" w:right="0" w:firstLine="{first}"/><w:jc w:val="{jc}"/></w:pPr>')
def style(sid, name, based="Normal", p="", r="", custom=False, typ="paragraph"):
    cs = ' w:customStyle="1"' if custom else ""
    return (f'<w:style w:type="{typ}"{cs} w:styleId="{sid}"><w:name w:val="{name}"/>'
            f'{f"<w:basedOn w:val=\"{based}\"/>" if based else ""}<w:qFormat/>{p}{r}</w:style>')

# recuo de primeira linha do modelo UFPR: 1,5 cm = 851 twips
RECUO_PARAGRAFO = 851
NEW = {
 "Normal": style("Normal", "Normal", None, ppr("both", 360, 0, 0, 0), rpr(24), typ="paragraph"),
 "BodyText": style("BodyText", "Body Text", "Normal", ppr("both", 360, 0, 0, RECUO_PARAGRAFO), rpr(24)),
 "FirstParagraph": style("FirstParagraph", "First Paragraph", "BodyText", ppr("both", 360, 0, 0, RECUO_PARAGRAFO), rpr(24)),
 "Compact": style("Compact", "Compact", "BodyText", ppr("left", 240, 0, 0, 0), rpr(20)),
 "Heading1": style("Heading1", "heading 1", "Normal", ppr("left", 360, 240, 240, 0, keep=True), rpr(24, b=True)),
 "Heading2": style("Heading2", "heading 2", "Normal", ppr("left", 360, 240, 120, 0, keep=True), rpr(24, b=True)),
 "Heading3": style("Heading3", "heading 3", "Normal", ppr("left", 360, 120, 120, 0, keep=True), rpr(24, b=True)),
 "Caption": style("Caption", "caption", "Normal", ppr("left", 240, 120, 120, 0, keep=True), rpr(20)),
 "TableCaption": style("TableCaption", "Table Caption", "Caption", ppr("left", 240, 120, 120, 0, keep=True), rpr(20)),
 "ImageCaption": style("ImageCaption", "Image Caption", "Caption", ppr("left", 240, 60, 120, 0), rpr(20)),
 "BlockText": style("BlockText", "Block Text", "Normal", ppr("both", 240, 0, 240, 0, left=2268), rpr(20)),
 "Figure": style("Figure", "Figure", "Normal", ppr("center", 240, 120, 120, 0), rpr(24)),
 "CaptionedFigure": style("CaptionedFigure", "Captioned Figure", "Normal", ppr("center", 240, 120, 120, 0), rpr(24)),
}
# Recuo antes de CURITIBA/ano, em twips: empurra local e ano para o pé da folha de rosto (ajustado por renderização).
CAPA_LOCAL_RECUO = 7000
CUSTOM = {
 "Capa": style("Capa", "Capa", "Normal", ppr("center", 240, 0, 0, 0), rpr(24), custom=True),
 "CapaTitulo": style("CapaTitulo", "Capa Titulo", "Normal", ppr("center", 360, 0, 240, 0), rpr(24, b=True), custom=True),
 "CapaNegrito": style("CapaNegrito", "Capa Negrito", "Normal", ppr("center", 240, 0, 0, 0), rpr(24, b=True), custom=True),
 "CapaLocal": style("CapaLocal", "Capa Local", "Normal", ppr("center", 240, CAPA_LOCAL_RECUO, 0, 0), rpr(24, b=True), custom=True),
 "Natureza": style("Natureza", "Natureza", "Normal", ppr("both", 240, 0, 0, 0, left=4536), rpr(20), custom=True),
 # primeira página do texto (modelo UFPR): título em caixa mista, negrito, centralizado; autores em caixa mista, à esquerda
 "TituloArtigo": style("TituloArtigo", "Titulo Artigo", "Normal", ppr("center", 360, 0, 240, 0), rpr(24, b=True), custom=True),
 "AutoresArtigo": style("AutoresArtigo", "Autores Artigo", "Normal", ppr("left", 240, 0, 240, 0), rpr(24), custom=True),
 "Resumo": style("Resumo", "Resumo", "Normal", ppr("both", 240, 0, 240, 0), rpr(24), custom=True),
 "TituloCentro": style("TituloCentro", "Titulo Centro", "Normal", ppr("center", 360, 240, 240, 0, keep=True), rpr(24, b=True), custom=True),
 "Referencia": style("Referencia", "Referencia", "Normal", ppr("left", 240, 0, 240, 0), rpr(24), custom=True),
 "Fonte": style("Fonte", "Fonte", "Normal", ppr("left", 240, 60, 240, 0), rpr(20), custom=True),
 "FonteCentro": style("FonteCentro", "Fonte Centro", "Normal", ppr("center", 240, 60, 240, 0), rpr(20), custom=True),
 "Legenda": style("Legenda", "Legenda", "Normal", ppr("left", 240, 240, 120, 0, keep=True), rpr(20, b=True), custom=True),
 "LegendaCentro": style("LegendaCentro", "Legenda Centro", "Normal", ppr("center", 240, 240, 120, 0, keep=True), rpr(20, b=True), custom=True),
}

# Quebra de seção: a folha de rosto e o texto pré-textual (resumo e abstract) são contados e não numerados;
# a numeração aparece a partir da Introdução. Esta quebra fecha a primeira seção (sem cabeçalho).
SECT_BREAK = ('```{=openxml}\n<w:p><w:pPr><w:sectPr><w:pgSz w:w="11906" w:h="16838"/>'
              '<w:pgMar w:top="1701" w:right="1134" w:bottom="1134" w:left="1701" w:header="709" w:footer="567" w:gutter="0"/>'
              '</w:sectPr></w:pPr></w:p>\n```')

# Seção final (segunda seção, da Introdução em diante): cabeçalho com número de página, à direita, em 10 pt.
# {ID_CAB} recebe o identificador do cabeçalho no pacote de saída.
SECT_XML = ('<w:sectPr><w:headerReference w:type="default" r:id="{ID_CAB}"/>'
            '<w:pgSz w:w="11906" w:h="16838"/><w:pgMar w:top="1701" w:right="1134" w:bottom="1134" w:left="1701" w:header="709" w:footer="567" w:gutter="0"/></w:sectPr>')

def build_reference():
    shutil.copy(REF_IN, REF)
    zin = zipfile.ZipFile(REF_IN)
    files = {n: zin.read(n) for n in zin.namelist()}
    st = files["word/styles.xml"].decode("utf8")
    # fontes do tema (Calibri, Cambria) viram Arial; tira os atributos de tema para que valha a fonte explícita
    st = re.sub(r'\s(?:ascii|hAnsi|eastAsia|cs)Theme="[^"]*"', "", st)
    st = st.replace("Calibri", "Arial").replace("Cambria", "Arial")
    # docDefaults: Arial 12
    st = re.sub(r"<w:docDefaults>.*?</w:docDefaults>",
        '<w:docDefaults><w:rPrDefault><w:rPr>' + ARIAL + '<w:sz w:val="24"/><w:szCs w:val="24"/><w:lang w:val="pt-BR"/></w:rPr></w:rPrDefault>'
        '<w:pPrDefault><w:pPr><w:spacing w:after="0" w:line="360" w:lineRule="auto"/></w:pPr></w:pPrDefault></w:docDefaults>', st, flags=re.S)
    for sid, xml in NEW.items():
        pat = re.compile(r'<w:style [^>]*w:styleId="%s".*?</w:style>' % sid, re.S)
        if pat.search(st): st = pat.sub(lambda m: xml, st, count=1)
        else: st = st.replace("</w:styles>", xml + "</w:styles>")
    for sid, xml in CUSTOM.items():
        st = re.sub(r'<w:style [^>]*w:styleId="%s".*?</w:style>' % sid, "", st, flags=re.S)
        st = st.replace("</w:styles>", xml + "</w:styles>")
    # tabela: só linhas horizontais superior e inferior (ABNT)
    tb = ('<w:tblPr><w:tblBorders><w:top w:val="single" w:sz="8" w:space="0" w:color="000000"/>'
          '<w:bottom w:val="single" w:sz="8" w:space="0" w:color="000000"/></w:tblBorders>'
          '<w:tblCellMar><w:left w:w="57" w:type="dxa"/><w:right w:w="57" w:type="dxa"/></w:tblCellMar></w:tblPr>')
    st = re.sub(r'(<w:style [^>]*w:styleId="Table".*?)<w:tblPr>.*?</w:tblPr>', lambda m: m.group(1) + tb, st, count=1, flags=re.S)
    files["word/styles.xml"] = st.encode("utf8")
    # cabeçalho com número de página: à direita, 10 pt (modelo UFPR)
    rpr10 = '<w:rPr>' + ARIAL + '<w:sz w:val="20"/><w:szCs w:val="20"/></w:rPr>'
    cabecalho = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<w:hdr xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
      '<w:p><w:pPr><w:jc w:val="right"/></w:pPr>'
      '<w:r>' + rpr10 + '<w:fldChar w:fldCharType="begin"/></w:r>'
      '<w:r>' + rpr10 + '<w:instrText xml:space="preserve"> PAGE </w:instrText></w:r>'
      '<w:r>' + rpr10 + '<w:fldChar w:fldCharType="separate"/></w:r>'
      '<w:r>' + rpr10 + '<w:t>2</w:t></w:r>'
      '<w:r>' + rpr10 + '<w:fldChar w:fldCharType="end"/></w:r></w:p></w:hdr>')
    files["word/header1.xml"] = cabecalho.encode("utf8")
    rels = files.get("word/_rels/document.xml.rels", b"").decode("utf8")
    if 'Target="header1.xml"' not in rels:
        rels = rels.replace("</Relationships>", '<Relationship Id="rIdHeaderABNT" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/header" Target="header1.xml"/></Relationships>')
    files["word/_rels/document.xml.rels"] = rels.encode("utf8")
    ct = files["[Content_Types].xml"].decode("utf8")
    if "/word/header1.xml" not in ct:
        ct = ct.replace("</Types>", '<Override PartName="/word/header1.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.header+xml"/></Types>')
    files["[Content_Types].xml"] = ct.encode("utf8")
    with zipfile.ZipFile(REF, "w", zipfile.ZIP_DEFLATED) as z:
        for n, b in files.items(): z.writestr(n, b)
    print("reference ok")

COVER = """::: {custom-style="Capa"}
UNIVERSIDADE FEDERAL DO PARANÁ
:::

::: {custom-style="Capa"}

:::

::: {custom-style="CapaNegrito"}
CORREA, João Kleber Kleis (GRR 20231134)

FERNANDES, Lucas Gabriel da Silva (GRR 20231143)

MARTINS, Guilherme Vieira (GRR 20231093)

OLIVEIRA, Vitor José da Silva (GRR 20245416)

RODRIGUES, Marcos Felipe Lopes (GRR 20242677)
:::

::: {custom-style="Capa"}

:::

::: {custom-style="CapaTitulo"}
SALÁRIO MÉDIO REAL FORMAL E ESTRUTURA PRODUTIVA NOS MUNICÍPIOS DA REGIÃO METROPOLITANA DE CURITIBA, 2012 A 2021
:::

::: {custom-style="Capa"}

:::

::: {custom-style="Capa"}

:::

::: {custom-style="Natureza"}
Trabalho final apresentado à disciplina SE614 Econometria I, do Curso de Ciências Econômicas, Setor de Ciências Sociais Aplicadas, Universidade Federal do Paraná, como requisito parcial à aprovação na disciplina.

Professor: Prof. Dr. Marcos Minoru Hasegawa
:::

::: {custom-style="CapaLocal"}
CURITIBA
:::

::: {custom-style="CapaNegrito"}
2026
:::

```{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
```

"""

def limpar_marcas(body):
    """Remove marcas de revisão e caminhos internos: o docx final traz só o conteúdo do artigo."""
    # parágrafo de conferência pendente (seção 2)
    body = re.sub(r"^\[a confirmar na fonte antes da entrega:[^\n]*\n*", "", body, flags=re.M)
    body = body.replace("Curitiba recebe o valor zero [presunção da modelagem: a coordenada do marco zero não foi localizada].",
                        "Curitiba recebe o valor zero, porque a coordenada oficial do marco zero não foi localizada.")
    body = body.replace(" [detalhe a confirmar]", "")
    body = body.replace(" [presunção da modelagem]", "")
    body = body.replace("[presunção da modelagem]", "")
    # referências: notas de conferência entre colchetes
    body = re.sub(r"\s*\[[^\[\]\n]*(?:confirm|conferir|consultado|leitura parcial|presunção)[^\[\]\n]*\]", "", body)
    body = re.sub(r"\s*Acesso em:\s*\.", "", body)
    body = body.replace(" Texto disponível em referencias_baixadas/.", "")
    # referências a arquivos e pastas internas
    body = re.sub(r"\s*\(ver `[^`]*`\)", "", body)
    body = re.sub(r"\s*\(arquivo completo em `[^`]*`\)", "", body)
    body = re.sub(r"\s*\([\w\-]+\.(?:png|csv|gif)\)", "", body)
    body = re.sub(r"^FONTE: [^\n]*`[^\n]*$", "FONTE: O autor (2026).", body, flags=re.M)
    body = re.sub(r"`[^`\n]*[/.][^`\n]*`", "", body)
    body = re.sub(r"[ \t]+([.,;)])", r"\1", body)
    body = body.replace(",.", ".").replace("..", ".")
    body = re.sub(r"\n{3,}", "\n\n", body)
    return body

def estilizar_legendas(body):
    """Legendas e fontes no modelo UFPR: TABELA com título à esquerda; FIGURA e QUADRO centralizados;
    a FONTE segue o tipo da legenda que a antecede. Fonte e legenda em 10 pt."""
    saida, tipo = [], None
    for linha in body.split("\n"):
        m = re.match(r"^\*\*(TABELA|FIGURA|QUADRO|LEGENDA DA FIGURA)[^\n]*\*\*$", linha)
        if m:
            tipo = m.group(1)
            estilo = "Legenda" if tipo == "TABELA" else "LegendaCentro"
            saida.append('::: {custom-style="%s"}\n%s\n:::' % (estilo, linha))
        elif linha.startswith("FONTE: "):
            estilo = "Fonte" if tipo == "TABELA" else "FonteCentro"
            saida.append('::: {custom-style="%s"}\n%s\n:::' % (estilo, linha))
            tipo = None
        else:
            saida.append(linha)
    return "\n".join(saida)

def build_markdown():
    t = open(os.path.join(ROOT, "artigo", "ARTIGO_rascunho_v2.md"), encoding="utf-8").read()
    lines = t.split("\n")
    titulo = lines[0].lstrip("# ").strip()
    # remove o título (já está na capa e na primeira página do texto); os autores e GRR ficam ao fim das referências
    body = "\n".join(lines[1:])
    body = body.lstrip("\n")
    # Resumo e Abstract como estilos próprios
    body = re.sub(r"^## Resumo\n", "## RESUMO\n\n", body, flags=re.M)
    body = re.sub(r"^## Abstract\n", "## ABSTRACT\n\n", body, flags=re.M)
    # primeira página do texto: título (modelo UFPR), antes do RESUMO
    bloco_titulo = '::: {custom-style="TituloArtigo"}\n' + titulo + '\n:::\n\n'
    body = body.replace("## RESUMO\n\n", bloco_titulo + "## RESUMO\n\n", 1)
    # referências: título centralizado (sem marca de título de seção, para não numerar)
    body = re.sub(r"^## REFERÊNCIAS\n", '::: {custom-style="TituloCentro"}\nREFERÊNCIAS\n:::\n\n', body, flags=re.M)
    # quebra de seção antes da Introdução: numeração visível a partir dela
    body = body.replace("## 1 INTRODUÇÃO", SECT_BREAK + "\n\n## 1 INTRODUÇÃO", 1)
    # figuras: [imagem: caminho, ...] -> imagem de 16 cm
    body = re.sub(r"^\[imagem: ([^,;\]]+)[^\]]*\]$", lambda m: f"![]({m.group(1)}){{width=16cm}}", body, flags=re.M)
    # legendas e fontes no modelo UFPR (tamanho 10 pt; alinhamento por tipo)
    body = estilizar_legendas(body)
    # bloco de referências com estilo ABNT (sem recuo, espaçado); títulos das obras em negrito (uniforme)
    m = re.search(r"REFERÊNCIAS\n:::\n\n(.*?)(?=\n## APÊNDICE A)", body, flags=re.S)
    if m:
        bloco = m.group(1).strip("\n")
        bloco = re.sub(r"(?<!\*)\*(?!\*)([^*\n]+?)(?<!\*)\*(?!\*)", r"**\1**", bloco)
        body = body[:m.start(1)] + '::: {custom-style="Referencia"}\n' + bloco + '\n:::\n\n' + body[m.end(1):]
    body = re.sub(r"^(Este trabalho estima[^\n]*)$", lambda m: '::: {custom-style="Resumo"}\n' + m.group(1) + '\n:::', body, flags=re.M)
    body = re.sub(r"^(This paper estimates[^\n]*)$", lambda m: '::: {custom-style="Resumo"}\n' + m.group(1) + '\n:::', body, flags=re.M)
    # resumo: palavras-chave e abstract com estilo Resumo
    body = re.sub(r"^(\*\*Palavras-chave:\*\*[^\n]*)$", lambda m: '::: {custom-style="Resumo"}\n' + m.group(1) + '\n:::', body, flags=re.M)
    body = re.sub(r"^(\*\*Keywords:\*\*[^\n]*)$", lambda m: '::: {custom-style="Resumo"}\n' + m.group(1) + '\n:::', body, flags=re.M)
    body = limpar_marcas(body)
    open(os.path.join(S, "corpo.md"), "w", encoding="utf-8").write(COVER + body)
    print("markdown ok", len(COVER + body))

def run():
    cmd = ["pandoc", os.path.join(S, "corpo.md"), "-f", "markdown+raw_attribute", "-t", "docx",
           "--reference-doc", REF, "--shift-heading-level-by=-1", "--resource-path", ROOT,
           "-o", OUT]
    r = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
    print("pandoc rc", r.returncode, r.stderr[:800])
    if r.returncode != 0:
        raise SystemExit("pandoc falhou")
    fixar_secao_final(OUT)
    print("saved", OUT, os.path.getsize(OUT) if os.path.exists(OUT) else None)

def fixar_secao_final(caminho):
    """O pandoc grava <w:sectPr/> vazio no fim do corpo e ignora o cabeçalho do documento de referência.
    Esta etapa grava a seção final com o cabeçalho numerado; a quebra da folha de rosto já vem no corpo."""
    with zipfile.ZipFile(caminho) as zin:
        partes = {n: zin.read(n) for n in zin.namelist()}
    rels = partes["word/_rels/document.xml.rels"].decode("utf8")
    m = re.search(r'<Relationship[^>]*Target="header1\.xml"[^>]*/>', rels)
    if not m:
        raise SystemExit("cabeçalho ausente no pacote de saída")
    id_cab = re.search(r'Id="([^"]+)"', m.group(0)).group(1)
    sect = SECT_XML.replace("{ID_CAB}", id_cab)
    doc = partes["word/document.xml"].decode("utf8")
    if 'xmlns:r=' not in doc[:3000]:
        doc = doc.replace("<w:document ", '<w:document xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" ', 1)
    pos = doc.rfind("<w:sectPr")
    fim = doc.find("</w:body>", pos) if pos >= 0 else -1
    if pos < 0 or fim < 0 or doc[pos:fim].count("<w:sectPr") != 1:
        raise SystemExit("seção final não encontrada")
    doc = doc[:pos] + sect + doc[fim:]
    partes["word/document.xml"] = doc.encode("utf8")
    tmp = caminho + ".tmp"
    with zipfile.ZipFile(tmp, "w", zipfile.ZIP_DEFLATED) as z:
        for nome, b in partes.items(): z.writestr(nome, b)
    os.replace(tmp, caminho)
    print("seção final fixada com cabeçalho", id_cab)

if __name__ == "__main__":
    build_reference(); build_markdown(); run()
