# frozen_string_literal: true

module WorkloadPaths
  class Path1184
    INDEX = 1184
    MODEL_OFFSETS = [66, 38, 112, 183, 194, 65, 109, 87, 93, 39, 123].freeze
    SALT = 19443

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
