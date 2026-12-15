import sys
from pathlib import Path
import gradio as gr

base = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(base / "rag-engine"))
from gemini_qa_chain import answer, build

index = build(
    base.parent / "samples/inputs"
    if (base.parent / "samples/inputs").exists()
    else base / "inputs"
)
if __name__ == "__main__":
    gr.Interface(
        lambda question: answer(question, index),
        "text",
        "text",
        title="Migration evidence desk",
    ).launch(server_name="0.0.0.0", share=False)
