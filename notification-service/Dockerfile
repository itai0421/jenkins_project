FROM golang:1.20
WORKDIR /app
COPY . .
RUN go build -o app cmd/main.go   # בניית בינארי
CMD ["./app"]                     # הרצת השירות
