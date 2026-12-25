rgs = {

  rg1 = {
    name      = "rg-sandeep"
    location = "eastus"

  }
}

  storage_account = {
    
    stg = {
      name                     = "lovemyboy123"
      resource_group_name      = "rg-sandeep"
      location                 = "eastus"
      account_tier             = "Standard"
      account_replication_type = "LRS"

    }
  }
