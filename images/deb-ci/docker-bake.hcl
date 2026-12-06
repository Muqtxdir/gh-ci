variable "GITHUB_SHA" { default = "" }

function "oci_labels" {
  params = [release]
  result = {
    for key, value in {
      "org.opencontainers.image.title"       = "deb-ci"
      "org.opencontainers.image.description" = "debian packaging tools on zarya, the image the deb-* workflows run in."
      "org.opencontainers.image.version"     = release
      "org.opencontainers.image.url"         = "https://github.com/Muqtxdir/gh-ci"
      "org.opencontainers.image.source"      = "https://github.com/Muqtxdir/gh-ci"
      "org.opencontainers.image.revision"    = GITHUB_SHA
      "org.opencontainers.image.vendor"      = "Muqtxdir"
      "org.opencontainers.image.authors"     = "https://github.com/Muqtxdir"
    } : key => value if value != ""
  }
}

target "default" {
  name   = "deb-ci-${release}"
  matrix = {
    release = [
      "lts",
      "latest",
    ]
  }

  dockerfile = "Dockerfile"
  contexts = {
    zarya = "docker-image://ghcr.io/muqtxdir/container-images/zarya:${release}"
  }

  pull   = true
  attest = ["type=provenance,disabled=true"]

  tags = [
    "ghcr.io/muqtxdir/gh-ci/deb-ci:${release}-${split("/", BAKE_LOCAL_PLATFORM)[1]}",
  ]
  labels      = oci_labels(release)
  annotations = [for key, value in oci_labels(release) : "manifest:${key}=${value}"]
}
