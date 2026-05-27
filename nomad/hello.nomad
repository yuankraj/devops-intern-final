# Nomad Job Specification — hello-devops
# Deploys the hello-devops Docker container as a service.
#
# Usage:
#   nomad job run nomad/hello.nomad

job "hello-devops" {
  datacenters = ["dc1"]
  type        = "service"

  group "app" {
    count = 1

    task "hello" {
      driver = "docker"

      config {
        image = "hello-devops:latest"
      }

      resources {
        cpu    = 100   # 100 MHz
        memory = 64    # 64 MB
      }

      logs {
        max_files     = 3
        max_file_size = 5
      }
    }

    restart {
      attempts = 3
      interval = "5m"
      delay    = "15s"
      mode     = "fail"
    }
  }
}
