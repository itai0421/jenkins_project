FROM python:3.10
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt   # התקנת תלויות
CMD ["python", "app/main.py"]         # הרצת השירות
