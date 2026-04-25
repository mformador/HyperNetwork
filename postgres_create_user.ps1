$DB_CONTAINER = "hyper-postgres"
$DB_NAME = "hyper-db"
$DB_USER = "hyper"

$sql = @"
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    user_name VARCHAR(99)
);

INSERT INTO users (id, user_name) VALUES (99, 'hyper-user');
"@

$sql | docker exec -i $DB_CONTAINER psql -U $DB_USER -d $DB_NAME

if ($LASTEXITCODE -eq 0) {
    Write-Host "Database setup complete: Table 'users' created and record inserted."
} else {
    Write-Host "Error: Failed to execute SQL commands inside the Docker container."
}
