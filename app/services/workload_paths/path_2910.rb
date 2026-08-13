# frozen_string_literal: true

module WorkloadPaths
  class Path2910
    INDEX = 2910
    MODEL_OFFSETS = [78, 114, 10, 109, 115, 65, 177, 26, 69, 144, 170, 75].freeze
    SALT = 78537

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
