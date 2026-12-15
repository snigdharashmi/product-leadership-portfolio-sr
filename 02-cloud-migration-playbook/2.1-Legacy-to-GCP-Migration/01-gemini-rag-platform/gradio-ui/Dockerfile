FROM python:3.12-slim
WORKDIR /app
COPY 01-gemini-rag-platform/gradio-ui/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY 01-gemini-rag-platform .
COPY samples/inputs inputs
USER 10001
ENV HOME=/tmp
EXPOSE 7860
CMD ["python","gradio-ui/app.py"]
