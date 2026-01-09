resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = "saas"

  private_cluster_enabled = true

  identity {
    type = "SystemAssigned"
  }

  default_node_pool {
    name           = "system"
    node_count     = 2
    vm_size        = "Standard_D2s_v3"
    vnet_subnet_id = var.subnet_id
  }

network_profile {
  network_plugin    = "azure"
  load_balancer_sku = "standard"

  service_cidr       = "10.1.0.0/16"
  dns_service_ip     = "10.1.0.10"
}
  role_based_access_control_enabled = true
}
