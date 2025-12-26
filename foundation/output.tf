output "name" {
  description = "Map of all RG names"
  value       = tomap({ for key, mod in module.resource_groups : key => mod.name })
}

output "vnet_name" {
  description = "Name of the VNet"
  value       = module.vnet.name
}

output "vnet_id" {
  description = "ID of the VNet"
  value       = module.vnet.id
}

output "subnet_ids" {
  description = "Map of subnet names to their IDs"
  value = tomap({
    for key, inst in module.subnets :
    key => inst.id     # <-- use `id` instead of `subnet_id`
  })
}


output "nsg_id" {
  description = "ID of the NSG attached to the VM"
  value       = module.vm_nsg.nsg_id
}

output "nic_id" {
  description = "ID of the NIC attached to the VM"
  value       = module.vm_nic.nic_id
}


output "vm_id" {
  description = "ID of the Windows VM"
  value       = module.vm.vm_id
}


