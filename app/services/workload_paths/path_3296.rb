# frozen_string_literal: true

module WorkloadPaths
  class Path3296
    INDEX = 3296
    MODEL_OFFSETS = [139, 196, 46, 158, 153, 95, 127].freeze
    SALT = 15680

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
