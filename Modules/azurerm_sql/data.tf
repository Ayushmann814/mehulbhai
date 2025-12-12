# AAD user ka object fetch karne ke liye
data "azuread_user" "sql_tf" {
  user_principal_name = "Ayush.saxena814_outlook.com#EXT#@Ayushsaxena814outlook.onmicrosoft.com"  # <-- yahan apna AAD user de do
}
