# frozen_string_literal: true

module WorkloadPaths
  class Path1362
    INDEX = 1362
    MODEL_OFFSETS = [4, 186, 161, 187, 89, 59, 87, 56, 199].freeze
    SALT = 43065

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
