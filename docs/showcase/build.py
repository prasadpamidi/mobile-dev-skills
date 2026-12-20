"""Build docs/showcase/scorecard.html from evals/reports/review-macro-today.json.

Render frames with headless Chrome (#t=<ms>, #h=640 for the social preview) and join them with ffmpeg.
"""
import json, pathlib
root = pathlib.Path(__file__).resolve().parents[2]
data = json.loads((root / "evals/reports/review-macro-today.json").read_text())
tpl = (pathlib.Path(__file__).parent / "scorecard.template.html").read_text()
(pathlib.Path(__file__).parent / "scorecard.html").write_text(tpl.replace("__DATA__", json.dumps(data)))
