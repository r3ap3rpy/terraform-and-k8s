resource "kubernetes_service_v1" "tfdemo" {
	metadata {
		name = "tfdemo"
		namespace = kubernetes_namespace_v1.tfdemo.metadata[0].name
	}
	spec {
		selector = {
			app = "tfdemo"
		}
		port {
			port = 80
			target_port = 8080
		}
		type = "ClusterIP"
	}
}
