# frozen_string_literal: true

module WorkloadPaths
  class Path0486
    INDEX = 486
    MODEL_OFFSETS = [42, 119, 85, 179, 78, 167, 12, 168].freeze
    SALT = 40600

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
