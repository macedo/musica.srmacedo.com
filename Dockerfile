# Build. Imagens fixadas por digest: o Dependabot abre PR quando sai uma
# nova (correções de segurança), e o merge reconstrói o container no deploy.
FROM golang:1.27@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a AS build
WORKDIR /src
COPY go.mod ./
RUN go mod download
COPY *.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/musica .

# Runtime: imagem mínima, sem shell, usuário não-root
FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
WORKDIR /app
COPY --from=build /out/musica /app/musica
COPY static /app/static
ENV ENV=production PORT=8080
EXPOSE 8080
USER nonroot:nonroot
ENTRYPOINT ["/app/musica"]
