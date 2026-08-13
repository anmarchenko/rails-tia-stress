# frozen_string_literal: true

module WorkloadPaths
  class Path1851
    INDEX = 1851
    MODEL_OFFSETS = [112, 172, 50, 130, 7, 199, 102].freeze
    SALT = 51478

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
