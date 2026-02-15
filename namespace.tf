resource "kubernetes_namespace_v1" "tfdemo" {
	metadata {
		name = "tfdemo"
	}
}
