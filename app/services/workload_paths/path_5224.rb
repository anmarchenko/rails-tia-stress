# frozen_string_literal: true

module WorkloadPaths
  class Path5224
    INDEX = 5224
    MODEL_OFFSETS = [90, 199, 52, 179, 17, 133, 23, 80, 196, 48].freeze
    SALT = 64060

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
