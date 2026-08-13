# frozen_string_literal: true

module WorkloadPaths
  class Path1675
    INDEX = 1675
    MODEL_OFFSETS = [186, 91, 12, 31, 172, 195, 50, 74, 194, 13, 198].freeze
    SALT = 38709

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
