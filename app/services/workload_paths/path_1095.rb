# frozen_string_literal: true

module WorkloadPaths
  class Path1095
    INDEX = 1095
    MODEL_OFFSETS = [5, 141, 172, 28, 94, 78, 20, 169, 152, 134].freeze
    SALT = 33136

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
