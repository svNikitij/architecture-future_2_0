output "postgres_host" {
  value = yandex_mdb_postgresql_cluster.postgres.host[0].fqdn
}

output "mongo_host" {
  value = yandex_mdb_mongodb_cluster.mongo.host[0].name
}
