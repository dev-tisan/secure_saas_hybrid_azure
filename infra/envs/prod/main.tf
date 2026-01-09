module "network" {
  source              = "../../modules/network"
  location            = "East US"
  resource_group_name = "saas-prod-rg"
}

module "aks" {
  source              = "../../modules/aks"
  cluster_name        = "saas-prod-aks"
  location            = "East US"
  resource_group_name = "saas-prod-rg"
  subnet_id           = module.network.subnet_id
}

module "acr" {
  source              = "../../modules/acr"
  acr_name            = "saasprodacr"
  location            = "East US"
  resource_group_name = "saas-prod-rg"
}
