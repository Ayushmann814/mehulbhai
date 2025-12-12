variable "sqlserver"{
    type = map(object({
    sqlserver_name = string
    rg = string
    location = string
    version = string
    administrator_login = string
    administrator_login_password = string
    tls_version = string
    
    
    }))
}