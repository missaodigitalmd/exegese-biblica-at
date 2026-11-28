"""Gera o .docx em ABNT de um trabalho do seminário: markdown -> pandoc -> acabamento no Word.

Uso: python gerar.py trabalho.json
Os caminhos do JSON são relativos à pasta do próprio JSON. Campos em SKILL.md.
"""
import json, os, re, subprocess, sys, tempfile

AQUI = os.path.dirname(os.path.abspath(__file__))
SUP = str.maketrans("⁰¹²³⁴⁵⁶⁷⁸⁹", "0123456789")
SUPRE = "[⁰¹²³⁴⁵⁶⁷⁸⁹]+"


def estilo(nome, txt):
    return f'::: {{custom-style="{nome}"}}\n{txt}\n:::'


def escapar(s):
    # asterisco de página (p. 161*) não é itálico; [20--] não vira meia-risca
    return re.sub(r"(?<=\d)\*(?=\))", r"\\*", s).replace("[20--]", r"[20\-\-]")


def montar(t, c):
    if c.get("inicio"):
        t = t[t.index(c["inicio"]):]
    linhas, notas = [], {}
    for ln in t.split("\n"):
        if ln.strip() == "---":
            continue
        m = re.match(rf"^({SUPRE}) (.*)$", ln)  # "¹ texto da nota" vira nota de rodapé
        if m:
            notas[m.group(1).translate(SUP)] = escapar(m.group(2))
            continue
        linhas.append(ln)
    t = "\n".join(linhas)
    t = re.sub(SUPRE, lambda m: f"[^{m.group(0).translate(SUP)}]", t)
    assert sorted(map(int, notas)) == list(range(1, len(notas) + 1)), f"notas fora de sequência: {sorted(notas)}"
    t = escapar(t)
    t = re.sub(r"(?m)^(?!- )(.+)\n(?=- )", r"\1\n\n", t)  # lista precisa de linha em branco antes
    sobe = c.get("subir_titulos", 0)
    if sobe:
        t = re.sub(r"^(#{2,6}) ", lambda m: "#" * (len(m.group(1)) - sobe) + " ", t, flags=re.M)
    t = re.sub(r"^(Quadro \d+ – .*)$", lambda m: estilo("Legenda Quadro", m.group(1)), t, flags=re.M)
    t = re.sub(r"^(Fonte: .*)$", lambda m: estilo("Fonte Quadro", m.group(1)), t, flags=re.M)
    if "\n# REFERÊNCIAS" in t:
        cab, refs = t.split("\n# REFERÊNCIAS")
        refs = "\n\n".join(estilo("Referencia ABNT", r.strip()) for r in refs.strip().split("\n\n"))
        t = cab + "\n# REFERÊNCIAS\n\n" + refs

    autor, titulo = c["autor"].upper(), c["titulo"].upper()
    local, ano = c["local"].upper(), str(c["ano"])
    natureza = c["natureza"] + (f"\n\nProfessor: {c['professor']}." if c.get("professor") else "")
    pre = [
        estilo("Capa Instituicao", c["instituicao"].upper()),
        estilo("Capa Autor", autor), estilo("Capa Titulo", titulo),
        estilo("Capa Local", local), estilo("Capa Ano", ano),
        estilo("Rosto Autor", autor), estilo("Rosto Titulo", titulo), estilo("Natureza", natureza),
        estilo("Capa Local", local), estilo("Capa Ano", ano),
    ]
    if c.get("sumario", True):
        pre += [estilo("Titulo Sumario", "SUMÁRIO"), estilo("Quebra", "[[SUMARIO]]")]
    pre.append(estilo("Quebra", "[[QUEBRA_SECAO]]"))
    rodape = "\n\n".join(f"[^{k}]: {v}" for k, v in sorted(notas.items(), key=lambda x: int(x[0])))
    return "\n\n".join(pre) + "\n\n" + t + "\n\n" + rodape + "\n", len(notas)


def main(cfg):
    base = os.path.dirname(os.path.abspath(cfg))
    c = json.load(open(cfg, encoding="utf8"))
    fonte, saida = (os.path.join(base, c[k]) for k in ("fonte", "saida"))
    md, n = montar(open(fonte, encoding="utf8").read(), c)
    tmp = tempfile.mkdtemp(prefix="docx-abnt-")
    md_path, bruto, pdf = (os.path.join(tmp, x) for x in ("saida.md", "bruto.docx", "conferencia.pdf"))
    open(md_path, "w", encoding="utf8", newline="\n").write(md)
    print(f"notas: {n} | travessões: {md.count(chr(8212))}")
    subprocess.run(["pandoc", md_path, "-t", "docx", "-o", bruto], check=True)
    # ponytail: timeout mata o PowerShell, não o Word; se estourar, fechar o WINWORD órfão pelo Gerenciador
    env = dict(os.environ, **({"DOCX_SEM_QUEBRA": "1"} if c.get("secoes_sem_quebra") else {}))
    subprocess.run(["powershell", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", os.path.join(AQUI, "acabamento.ps1"),
                    "-In", bruto, "-Out", os.path.abspath(saida), "-Pdf", pdf], check=True, timeout=300, env=env)
    print(f"docx: {saida}\npdf de conferência: {pdf}")


if __name__ == "__main__":
    main(sys.argv[1])
