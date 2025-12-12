resource "azurerm_mssql_server" "sql-tf" {
    for_each = var.sqlserver
  name                         = each.value.sqlserver_name
  resource_group_name          = each.value.rg
  location                     = each.value.location
  version                      = each.value.version
  administrator_login          = each.value.administrator_login
  administrator_login_password = each.value.administrator_login_password
  minimum_tls_version          = each.value.tls_version

  azuread_administrator  {

        login_username = data.azuread_user.sql_tf.user_principal_name
    object_id      = data.azuread_user.sql_tf.object_id
    }
  
  

  tags = {
    environment = "production"
  }
}