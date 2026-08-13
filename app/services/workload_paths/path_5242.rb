# frozen_string_literal: true

module WorkloadPaths
  class Path5242
    INDEX = 5242
    MODEL_OFFSETS = [46, 154, 41, 174, 133, 179, 38, 153, 71, 69, 137, 77].freeze
    SALT = 79328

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
