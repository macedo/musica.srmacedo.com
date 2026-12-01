# musica.srmacedo.com

Ferramentas para estudar guitarra. Site estático servido por um pequeno servidor Go.

- `/escalas`: escalas no braço da guitarra (várias afinações, canhoto, som de corda dedilhada).
- `/metronomo`: metrônomo com acentos, subdivisões, tap tempo e treino de velocidade.
- `/backing-track`: bateria, baixo e acordes no tom e na progressão escolhidos.
- `/campo-harmonico`: círculo das quintas e os acordes de cada tom, com graus, funções e progressões que abrem no backing track.
- `/afinador`: toca a nota de cada corda ou ouve a guitarra (microfone ou interface de áudio) e diz se precisa apertar ou soltar.

Os samples são todos CC0: bateria e baixo da Karoryfer Samples, piano da VCSL. A origem de cada arquivo está no `README.md` de cada pasta em `static/audio/`.

## Desenvolvimento

```bash
bin/dev              # servidor com reload em http://localhost:8080
bin/version-assets   # rode depois de mudar qualquer arquivo em static/css ou static/js
```

Deploy: veja [deploy/README.md](deploy/README.md).

## Atualizações

- **Dependabot** (`.github/dependabot.yml`) abre PRs toda segunda para módulos Go, imagens Docker (fixadas por digest) e GitHub Actions (fixadas por SHA).
- **CI** (`.github/workflows/ci.yml`) roda gofmt, `go vet`, testes, `govulncheck`, confere o `?v=` dos assets e builda a imagem em ARM. Também roda toda segunda, para pegar vulnerabilidades novas sem precisar de commit.
- **Auto-merge**: PRs do Dependabot de patch, minor (exceto imagens Docker) e digest são mesclados sozinhos quando o CI passa — e o merge na `main` faz o deploy. Majors e a troca de versão do Go (`golang:1.x` no Dockerfile + `go` no `go.mod`) ficam para revisão.
- Use uma versão do Go com suporte (as duas últimas); o CI e a imagem usam o patch mais recente da versão do `go.mod`.
