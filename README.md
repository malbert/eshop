# README

This project contains the code for the homework.

It uses a Rails application template... but does not use it, except for the tests.

# How to run the tests
Download the code on a local machine.
You have 2 possibilities.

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

## Models
I used PORO for modeling each entity:

### Product
It represents an element of the catalog.
Attributes: 
- code,
- currency: defaulted here in USD
- name: the name of the product
- price: the unit price of the product

### ProductOffer
It represents a discount. 
Attributes:
- discounted_product_code: the product for which the discount is available.
- minimum_amount: the minimum amount of products to be ordered to be eligible for the discount.
- discount: the % of discount to be applied.
- rule: a slug representing the formula to compute the discount.

Hypothesis:
- a rule is applicable on 1 item at a time.
- it is based on the given discount method. I foresee to refactor depending on the typde of discount.

### FeesTiering
It represents any fees that can be applied to a basket, based on its value (here delivery).
Attributes:
- budget_range: the value of the basket to which this tier applies to.
- price: the amount of fees to apply.

### BasketItem
The modelization of a line in a basket.
Attributes:
- Product: the product 
- Quantity; the ordered quantity for the product




## ProductCatalog
