# frozen_string_literal: true

module WorkloadPaths
  class Path5368
    INDEX = 5368
    MODEL_OFFSETS = [63, 166, 114, 127, 167, 172, 155, 147, 51].freeze
    SALT = 88484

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
