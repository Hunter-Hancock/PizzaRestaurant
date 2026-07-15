FROM golang:alpine

RUN apk add --no-cache nodejs npm netcat-openbsd

# Install tailwindcss using npm
RUN npm install --global tailwindcss@3.4.17

WORKDIR /dbproject

COPY . .

RUN go mod download

RUN go install github.com/a-h/templ/cmd/templ@v0.2.663

RUN templ generate

RUN tailwindcss -i ./view/css/app.css -o ./view/assets/css/styles.css

RUN go build -o bin/dbproject ./cmd
RUN go build -o bin/migrate ./cmd/migrate 

CMD ["./bin/dbproject"]
EXPOSE 3000
