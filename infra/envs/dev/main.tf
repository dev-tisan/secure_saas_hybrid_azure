module "network" {
  source              = "../../modules/network"
  location            = "East US"
  resource_group_name = "saas-dev-rg"
}

module "aks" {
  source              = "../../modules/aks"
  cluster_name        = "saas-dev-aks"
  location            = "East US"
  resource_group_name = "saas-dev-rg"
  subnet_id           = module.network.subnet_id
}

module "acr" {
  source              = "../../modules/acr"
  acr_name            = "saasdevacr"
  location            = "East US"
  resource_group_name = "saas-dev-rg"
}
