#Liberando acesso publico "Temporario"

#resource "azurerm_resource_group_template_deployment" "AllowRulePublic_DEV" {
#  count = var.env == "dev" ? 1 : 0
#  name                = "${var.function_app_name}-firewall"
#  resource_group_name = var.rg-name
#  deployment_mode     = "Incremental"
#  template_content = <<JSON
#{
#  "$schema": "https://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
#  "contentVersion": "1.0.0.0",
#  "variables": {
#    "_force_terraform_to_always_redeploy": "${timestamp()}"
#  },
#  "resources": [{
#     "type": "Microsoft.Web/sites/config",
#         "apiVersion": "2022-09-01",
#         "name": "${var.function_app_name}/web",
#         "location": "East US 2",
#         "properties": {
#            "publicNetworkAccess": "Enabled",
#            "scmIpSecurityRestrictions": [
#                    {
#                        "ipAddress": "AzureCloud",
#                        "action": "Allow",
#                        "tag": "ServiceTag",
#                        "priority": 100,
#                        "name": "Allow_Devops"
#                    },
#                    {
#                        "ipAddress": "Any",
#                        "action": "Deny",
#                        "priority": 2147483647,
#                        "name": "Deny all",
#                        "description": "Deny all access"
#                    }
#                ],
#                "scmIpSecurityRestrictionsDefaultAction": "Deny",
#                "scmIpSecurityRestrictionsUseMain": false
#         }
#    }
#  ]
#}
#JSON
#depends_on = [
#  var.function_pep,
#  var.function
#]
#}

resource "azurerm_resource_group_template_deployment" "AllowRulePublic_HML" {
  count = var.env == "hml" || var.env =="dev" ? 1 : 0
  name                = "${var.function_app_name}-firewall"
  resource_group_name = var.rg-name
  deployment_mode     = "Incremental"
  template_content = <<JSON
{
  "$schema": "https://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
  "contentVersion": "1.0.0.0",
  "variables": {
    "_force_terraform_to_always_redeploy": "${timestamp()}"
  },
  "resources": [{
     "type": "Microsoft.Web/sites/config",
         "apiVersion": "2022-09-01",
         "name": "${var.function_app_name}/web",
         "location": "East US 2",
         "properties": {
            "publicNetworkAccess": "Enabled",
            "ipSecurityRestrictions": [
                    {
                        "ipAddress": "54.233.197.81/32",
                        "action": "Allow",
                        "tag": "Default",
                        "priority": 96,
                        "name": "Sensedia04"
                    },
                    {
                        "ipAddress": "54.233.177.110/32",
                        "action": "Allow",
                        "tag": "Default",
                        "priority": 97,
                        "name": "Sensedia03"
                    },
                    {
                        "ipAddress": "54.232.208.191/32",
                        "action": "Allow",
                        "tag": "Default",
                        "priority": 98,
                        "name": "Sensedia02"
                    },
                    {
                        "ipAddress": "18.231.47.182/32",
                        "action": "Allow",
                        "tag": "Default",
                        "priority": 99,
                        "name": "Sensedia01"
                    },
                    {
                        "ipAddress": "201.56.138.210/32",
                        "action": "Allow",
                        "tag": "Default",
                        "priority": 100,
                        "name": "Compass01"
                    },
                    {
                        "ipAddress": "179.175.55.51/32",
                        "action": "Allow",
                        "tag": "Default",
                        "priority": 101,
                        "name": "Compass02"
                    },
                    {
                        "ipAddress": "Any",
                        "action": "Deny",
                        "priority": 2147483647,
                        "name": "Deny all",
                        "description": "Deny all access"
                    }
                ],
            "ipSecurityRestrictionsDefaultAction": "Deny",
            "scmIpSecurityRestrictions": [
                    {
                        "ipAddress": "AzureCloud",
                        "action": "Allow",
                        "tag": "ServiceTag",
                        "priority": 100,
                        "name": "Allow_Devops"
                    },
                    {
                        "ipAddress": "Any",
                        "action": "Deny",
                        "priority": 2147483647,
                        "name": "Deny all",
                        "description": "Deny all access"
                    }
                ],
                "scmIpSecurityRestrictionsDefaultAction": "Deny",
                "scmIpSecurityRestrictionsUseMain": false
         }
    }
  ]
}
JSON
depends_on = [
  var.function_pep,
  var.function
]
}

resource "azurerm_resource_group_template_deployment" "AllowRulePublic_PRD" {
  count = var.env == "infra" || var.env =="comer" ? 1 : 0
  name                = "${var.function_app_name}-firewall"
  resource_group_name = var.rg-name
  deployment_mode     = "Incremental"
  template_content = <<JSON
{
  "$schema": "https://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
  "contentVersion": "1.0.0.0",
  "variables": {
    "_force_terraform_to_always_redeploy": "${timestamp()}"
  },
  "resources": [{
     "type": "Microsoft.Web/sites/config",
         "apiVersion": "2022-09-01",
         "name": "${var.function_app_name}/web",
         "location": "East US 2",
         "properties": {
            "publicNetworkAccess": "Enabled",
            "ipSecurityRestrictions": [
                    {
                        "ipAddress": "Any",
                        "action": "Deny",
                        "priority": 2147483647,
                        "name": "Deny all",
                        "description": "Deny all access"
                    }
                ],
            "ipSecurityRestrictionsDefaultAction": "Deny",
            "scmIpSecurityRestrictions": [
                    {
                        "ipAddress": "AzureCloud",
                        "action": "Allow",
                        "tag": "ServiceTag",
                        "priority": 100,
                        "name": "Allow_Devops"
                    },
                    {
                        "ipAddress": "Any",
                        "action": "Deny",
                        "priority": 2147483647,
                        "name": "Deny all",
                        "description": "Deny all access"
                    }
                ],
                "scmIpSecurityRestrictionsDefaultAction": "Deny",
                "scmIpSecurityRestrictionsUseMain": false
         }
    }
  ]
}
JSON
depends_on = [
  var.function_pep,
  var.function
]
}


