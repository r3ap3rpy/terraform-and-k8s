resource "kubernetes_deployment_v1" "tfdemo" {

  metadata {
    name      = "tfdemo"
    namespace = kubernetes_namespace_v1.tfdemo.metadata[0].name

    labels = {
      app = "tfdemo"
    }
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = "tfdemo"
      }
    }

    template {
      metadata {
        labels = {
          app = "tfdemo"
        }
      }

      spec {
        container {
          name  = "tfdemoshadow"
          image = "r3ap3rpy/shadow:v1"

          port {
            container_port = 8080
          }

          resources {
            limits = {
              cpu    = "200m"
              memory = "128Mi"
            }
            requests = {
              cpu    = "100m"
              memory = "64Mi"
            }
          }
        }
      }
    }
  }
}

