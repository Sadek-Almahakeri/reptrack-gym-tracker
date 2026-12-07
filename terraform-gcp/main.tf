
resource "google_storage_bucket" "reptrack" {
  name          = var.bucket_name
  location      = var.region
  force_destroy = false

  uniform_bucket_level_access = true

  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }

  labels = {
    project     = "reptrack"
    environment = "dev"
  }
}
