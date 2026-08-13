# frozen_string_literal: true

module WorkloadPaths
  class Path0369
    INDEX = 369
    MODEL_OFFSETS = [168, 173, 20, 153, 124, 151, 52, 128, 13, 155].freeze
    SALT = 95475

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
