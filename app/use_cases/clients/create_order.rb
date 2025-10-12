module Clients
  class CreateOrder < BaseUseCase
    object :user, class: User
    object :cart, class: Cart, default: -> { Cart.build }

    def execute
    end
  end
end
