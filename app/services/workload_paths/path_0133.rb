# frozen_string_literal: true

module WorkloadPaths
  class Path0133
    INDEX = 133
    MODEL_OFFSETS = [125, 13, 154, 146, 132, 179].freeze
    SALT = 97831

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
