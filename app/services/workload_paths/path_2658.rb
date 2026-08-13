# frozen_string_literal: true

module WorkloadPaths
  class Path2658
    INDEX = 2658
    MODEL_OFFSETS = [85, 77, 194, 24, 57, 134, 113, 8].freeze
    SALT = 94563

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
