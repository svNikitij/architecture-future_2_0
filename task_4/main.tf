terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "= 0.170.0"
    }
  }
}

provider "yandex" {
  service_account_key_file = "D:\\Documents\\yc_svc_key\\key.txt"
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
}

resource "yandex_vpc_network" "main" {
  name = "main-network"
}

resource "yandex_vpc_subnet" "main" {
  name           = "main-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = var.cidr_blocks
}

resource "yandex_mdb_postgresql_cluster" "postgres" {
  name        = "pg-cluster"
  environment = "PRODUCTION"
  network_id  = yandex_vpc_network.main.id

  config {
    version = var.pg_version

    resources {
      resource_preset_id = "s2.micro"
      disk_type_id       = var.pg_disk_type   # например "network-ssd"
      disk_size          = var.pg_disk_size   # в GB
    }
  }

  host {
    zone      = var.zone
    subnet_id = yandex_vpc_subnet.main.id
  }
}

resource "yandex_mdb_postgresql_database" "appdb" {
  cluster_id = yandex_mdb_postgresql_cluster.postgres.id
  name       = var.pg_database_name
  owner      = var.pg_user
}

resource "yandex_mdb_postgresql_user" "pgusers" {
  cluster_id = yandex_mdb_postgresql_cluster.postgres.id
  name       = var.pg_user
  password   = var.pg_password
  
}


resource "yandex_mdb_mongodb_cluster" "mongo" {
  name        = "mongo-cluster"
  folder_id   = var.folder_id
  environment = "PRODUCTION"

  network_id = yandex_vpc_network.main.id

  cluster_config {
    version                        = var.mongo_version
    feature_compatibility_version  = var.mongo_version
  }

    resources {
      resource_preset_id = "s2.micro"     # 2 CPU / 4 GB RAM
      disk_size          = var.mongo_disk_size
      disk_type_id       = var.mongo_disk_type
    }
  

  host {
    zone_id   = var.zone
    subnet_id = yandex_vpc_subnet.main.id
  }

}
resource "yandex_mdb_mongodb_database" "appdb" {
  cluster_id = yandex_mdb_mongodb_cluster.mongo.id
  name       = var.mongo_db_name
}
resource "yandex_mdb_mongodb_user" "mongousers" {
  cluster_id = yandex_mdb_mongodb_cluster.mongo.id
  name       = var.mongo_username
  password   = var.mongo_password
}


# S3

resource "yandex_iam_service_account" "s3_sa" {
  name        = "s3serviceaccount"
  description = "Service account for Object Storage access"
}

resource "yandex_iam_service_account_static_access_key" "s3_sa_key" {
  service_account_id = yandex_iam_service_account.s3_sa.id
  description        = "Static key for S3 access"
}

resource "yandex_resourcemanager_folder_iam_binding" "s3_editor" {
  folder_id = var.folder_id
  role      = "storage.editor"
  members   = [
    "serviceAccount:${yandex_iam_service_account.s3_sa.id}"
  ]
}

resource "yandex_storage_bucket" "s3_bucket" {
  bucket = var.s3_bucket_name

  access_key = yandex_iam_service_account_static_access_key.s3_sa_key.access_key
  secret_key = yandex_iam_service_account_static_access_key.s3_sa_key.secret_key

  default_storage_class = "STANDARD"
  max_size              = var.s3_bucket_size
}
# VM for application server
resource "yandex_compute_instance" "app_server" {
  name        = "app-server"
  platform_id = "standard-v1"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = var.vm_image_id
      size     = var.vm_size
      type     = var.vm_disk_type
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.main.id
    nat       = true
  }
}



