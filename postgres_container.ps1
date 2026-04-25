docker rm -f hyper-postgres 2>$null

docker network inspect hyper-network 2>$null
if ($LASTEXITCODE -ne 0) {
    docker network create hyper-network
}

docker volume inspect hyper-volume 2>$null
if ($LASTEXITCODE -ne 0) {
    docker volume create hyper-volume
}

docker run -d `
  --name hyper-postgres `
  --network hyper-network `
  -e POSTGRES_PASSWORD=hyper2023 `
  -e POSTGRES_USER=hyper `
  -e POSTGRES_DB=hyper-db `
  -p 5432:5432 `
  -v hyper-volume:/var/lib/postgresql/data `
  postgres:15.3
