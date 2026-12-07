
output "bucket_name" {
  description = "RepTrack Google Cloud Storage bucket name"
  value       = google_storage_bucket.reptrack.name
}

output "bucket_url" {
  description = "Google Cloud Storage bucket URL"
  value       = google_storage_bucket.reptrack.url
}
