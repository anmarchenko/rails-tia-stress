# frozen_string_literal: true

module WorkloadPaths
  class Path5667
    INDEX = 5667
    MODEL_OFFSETS = [148, 119, 66, 162, 136, 29, 140, 30, 173].freeze
    SALT = 22580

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
