$ rails new cantina
$ rails g model profile first_name last_name email balance:numeric
$ rails g model Invoice date:date total:numeric profile:references
$ rails g model Product name description stock:integer price:float category:references
$ rails g model Detail product_price_per_unit:numeric product_quantity:integer product_total:numeric product:references invoice:references
$ rails g model Category name

$ rails g controller Profiles index show new edit
$ rails g controller Products index show new edit
$ rails g controller Categories index show new edit
$ rails g controller Details index show new edit
$ rails g controller Invoices index show new edit