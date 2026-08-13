# frozen_string_literal: true

module WorkloadPaths
  class Path3528
    INDEX = 3528
    MODEL_OFFSETS = [23, 127, 103, 10, 198, 120, 142, 131, 137, 104, 87, 51].freeze
    SALT = 12173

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
