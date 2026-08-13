# frozen_string_literal: true

module WorkloadPaths
  class Path0754
    INDEX = 754
    MODEL_OFFSETS = [153, 47, 56, 173, 90].freeze
    SALT = 36542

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
