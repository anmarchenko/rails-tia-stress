# frozen_string_literal: true

module WorkloadPaths
  class Path1032
    INDEX = 1032
    MODEL_OFFSETS = [31, 22, 82, 44, 66, 100, 152, 196, 172, 85, 121, 0].freeze
    SALT = 75195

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
