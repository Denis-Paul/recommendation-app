class RecommandationJob < ApplicationJob
  queue_as :default

  sidekiq_options retry: 5

  def perform(cart_id, product_id)
    RecommandationService.new(cart_id, product_id).perform
  end
end
