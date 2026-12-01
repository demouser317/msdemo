#%dw 2.0
output application/json
var root = if (payload.Customer?) payload.Customer else if (payload.GetCustomerResponse.Customer?) payload.GetCustomerResponse.Customer else payload
---
{
  customerId: (root.CustomerId default root.customerId default vars.customerId) as String,
  firstName: (root.FirstName default root.firstName default "") as String,
  lastName: (root.LastName default root.lastName default "") as String,
  email: (root.Email default root.email default "") as String,
  (phone: (root.Phone default root.phone) as String) if ((root.Phone default root.phone) != null),
  status: upper((root.Status default root.status default "ACTIVE") as String),
  (address: {
    (street: (root.Address.Street default root.address.street) as String) if ((root.Address.Street default root.address.street) != null),
    (city: (root.Address.City default root.address.city) as String) if ((root.Address.City default root.address.city) != null),
    (state: (root.Address.State default root.address.state) as String) if ((root.Address.State default root.address.state) != null),
    (postalCode: (root.Address.PostalCode default root.address.postalCode) as String) if ((root.Address.PostalCode default root.address.postalCode) != null),
    (country: (root.Address.Country default root.address.country) as String) if ((root.Address.Country default root.address.country) != null)
  }) if (root.Address? or root.address?)
}
