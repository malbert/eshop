# README

This project contains the code for the homework.

It uses a Rails application template.
I was asked to send the code quickly, so I use PORO for a first step.
I will push an update with active records on branch `active_records`.

# Remarks
To follow the guidelines, I used the word `basket`, but the word `cart` would be more suitable.
However I kept basket for ease of reading.

# How to run the tests
Download the code on a local machine.
You have 2 possibilities: local or docker.

## Local installation
You don't mind installing dependencies on your machine, then go for the normal setup:
Ensure first you have ruby 3.4.3 installed. If not, install it with your favourite ruby version manager.
```bash
bundle install
bundle rails create:db
rspec
```
## Docker

```bash
docker compose build app
docker compose run app bash
```
Within the container
```bash
bundle rails create:db
rspec
```
# Outcome
The examples of outcome are tested in the `spec/models/basket_spec.rb`.

# Code explanations
The `Basket` model can be initialized with 3 dependencies:
- product_catalog: An object containing all the products sold in the eshop.
- delivery_rules: An object handling the computation of the delivery fees.
- product_offers: An object computing the discount an order is eligible to.

These 3 objects are defaulted for ease of use to:
- `ProductCatalog`
- `DeliveryFeesEngine`
- `ProductOfferEngine`

The benefits are multiple:
- Injecting a mock for test purpose
- Having multiple rules/products/offers depending on the context (country, URL domain)

I split the code between 2 core concepts:
- models: a business representation of a persisted object (in db) or a business concept (e.g. a range of fees delivery)
- services: modeling a process

## Models
I used PORO for modeling each entity.

### Product
It represents an element of the catalog.
Attributes: 
- code,
- currency: defaulted here in USD
- name: the name of the product
- unit_price: the unit price of the product

### ProductOffer
It represents a discount. 
Attributes:
- discounted_product_code: the product for which the discount is available.
- minimum_amount: the minimum amount of products to be ordered to be eligible for the discount.
- discount: the % of discount to be applied.

Hypothesis:
- it is based on the given discount method. I foresee to refactor depending on the typde of discount.

### FeesTiering
It represents any fees that can be applied to a basket, based on its value (here delivery).
Attributes:
- budget_range: the value of the basket to which this tier applies to.
- price: the amount of fees to apply.
This object does not need to be persisted. Personal preference: I prefer working with Poro or ActiveModel than hash.

### BasketItem
The modelization of a line in a basket.
Attributes:
- Product: the product 
- Quantity; the ordered quantity for the product

## Services

### ProductCatalog
At the moment the product catalog contains only a static list of 3 products.
It would be the ideal place to add the ActiveRecord layer.

At the moment, it exposes only one methode `product(product_code)` that returns the product if existing.

### DeliveryFeesEngine
It exposes only one method `compute(basket_price)` that returns the delivery fees.

### ProductOfferEngine
It exposes only one method `compute_discount(basket_item)`.
This method checks if there are offers for the product (within basket), and compute the discount of these offers.

Hypothesis: This model takes into account that there cannot be multiple offers on the same product. They will be cumulated.
However, It would be possible to apply only the best by keeping more information about the applied discount (and not only the amount).


