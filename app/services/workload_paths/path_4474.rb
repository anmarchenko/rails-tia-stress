# frozen_string_literal: true

module WorkloadPaths
  class Path4474
    INDEX = 4474
    MODEL_OFFSETS = [131, 185, 73, 126, 87, 63, 191].freeze
    SALT = 84315

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
