docker rm -f hyper-adminer 2>$null

docker run -d `
  --name hyper-adminer `
  --network hyper-network `
  -p 8080:8080 `
  adminer:4.8.1
