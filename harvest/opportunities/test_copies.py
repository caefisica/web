"""Run: python3 -I test_copies.py"""

import json
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import copies  # noqa: E402
from copies import Copy, Element, from_html, heading, unwrap, without_furniture  # noqa: E402

DUTY = "Analizar la información climática que registran las estaciones de la red nacional cada día."


def filled(*steps):
    """The sections of a copy fed headings ("# Title"), lines and table rows (tuples)."""
    copy = Copy()
    for step in steps:
        if isinstance(step, tuple):
            copy.row(step)
        elif step.startswith("# "):
            copy.open(heading(step[2:]), step[2:])
        else:
            copy.lines.append(step)
    return {s["title"]: s["blocks"] for s in copy.result()}


def rewritten(first, second):
    """The date a copy keeps after its second write, and the sections it holds."""
    with tempfile.TemporaryDirectory() as copies.OUT:
        copies.write("a", first)
        with open(copies.path("a"), encoding="utf-8") as f:
            stored = json.load(f)
        with open(copies.path("a"), "w", encoding="utf-8") as f:
            json.dump({**stored, "read": "2020-01-01"}, f)
        copies.write("a", second)
        with open(copies.path("a"), encoding="utf-8") as f:
            stored = json.load(f)
    return stored["read"] == "2020-01-01", stored["sections"]


pages = [(100, [Element(2, 5, "Decenio de la Igualdad"), Element(50, 55, f"Línea {word}"), Element(92, 95, f"Página {n}")])
         for n, word in enumerate(("uno", "dos", "tres"), 1)]

CASES = [
    (heading("III. PERFIL DEL PUESTO"), "Perfil"),
    (heading("FUNCIONES DEL PUESTO:"), "Funciones"),
    (heading("Condiciones esenciales del contrato:"), "Condiciones"),
    (heading("V. CRONOGRAMA Y ETAPAS DEL PROCESO"), ""),
    (heading("Funciones que cumplió en su último empleo, según la constancia."), None),
    (heading("Bachiller en Física"), None),

    (unwrap(["Procesar series de datos", "climáticos de calidad.", "Elaborar informes."]),
     ["Procesar series de datos climáticos de calidad.", "Elaborar informes."]),
    (unwrap(["a) Analizar datos", "• Elaborar informes"]), ["- Analizar datos", "- Elaborar informes"]),
    (unwrap(["Inglés básico", "Público de dos años como mínimo en", "Lima"]),
     ["Inglés básico", "Público de dos años como mínimo en Lima"]),
    (unwrap(["Cursos:", "No aplica"]), []),
    (unwrap(["Escribir a rrhh@empresa.com.pe"]), ["Escribir a"]),

    # The rules of the contest name the sections again, after a heading that stays out.
    (filled("# FUNCIONES DEL PUESTO:", DUTY, DUTY.replace("climática", "sísmica"), "# IV. EVALUACIÓN",
            "Se descalifica al postulante.", "# FUNCIONES DEL PUESTO:", "Otra vez."),
     {"Funciones": [{"lines": [DUTY, DUTY.replace("climática", "sísmica")]}]}),
    (filled("# III. PERFIL DEL PUESTO", ("Requisitos", "Detalle"), ("Formación académica", "Bachiller en Física"),
            ("Experiencia", DUTY + "\n" + DUTY.replace("climática", "sísmica"))),
     {"Perfil": [{"label": "Formación académica", "lines": ["Bachiller en Física"]},
                 {"label": "Experiencia", "lines": [DUTY, DUTY.replace("climática", "sísmica")]}]}),
    (filled("# III. PERFIL DEL PUESTO", "Bachiller en Física"), {}),

    (from_html(f"<p>Buscamos un <b>físico</b></p><ul><li>{DUTY}</li><li>Manejo de R &amp; Python</li></ul>"
               "<p>Ofrecemos planilla desde el primer día.</p>"),
     [{"title": "Aviso", "blocks": [{"lines": ["Buscamos un físico", f"- {DUTY}", "- Manejo de R & Python",
                                                "Ofrecemos planilla desde el primer día."]}]}]),
    (from_html("<p>Aviso cerrado</p>"), []),

    ([[e.cells for e in page] for page in without_furniture(pages)], [["Línea uno"], ["Línea dos"], ["Línea tres"]]),

    (rewritten([{"title": "Perfil"}], [{"title": "Perfil"}]), (True, [{"title": "Perfil"}])),
    (rewritten([{"title": "Perfil"}], [{"title": "Funciones"}]), (False, [{"title": "Funciones"}])),
]

fails = [(got, want) for got, want in CASES if got != want]
for got, want in fails:
    print(f"FAIL got {got}, want {want}")

print("ok" if not fails else f"{len(fails)} failed")
sys.exit(1 if fails else 0)
