# frozen_string_literal: true

module WorkloadPaths
  class Path5142
    INDEX = 5142
    MODEL_OFFSETS = [155, 36, 71, 103, 57, 42, 185, 177, 141].freeze
    SALT = 29441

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
