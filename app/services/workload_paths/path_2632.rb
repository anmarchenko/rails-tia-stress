# frozen_string_literal: true

module WorkloadPaths
  class Path2632
    INDEX = 2632
    MODEL_OFFSETS = [169, 148, 105, 31, 129, 68, 58, 51].freeze
    SALT = 97378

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
