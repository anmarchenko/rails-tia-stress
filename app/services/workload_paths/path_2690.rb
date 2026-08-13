# frozen_string_literal: true

module WorkloadPaths
  class Path2690
    INDEX = 2690
    MODEL_OFFSETS = [172, 89, 78, 17, 18, 6, 150, 47, 48, 191].freeze
    SALT = 69229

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
