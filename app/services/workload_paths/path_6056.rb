# frozen_string_literal: true

module WorkloadPaths
  class Path6056
    INDEX = 6056
    MODEL_OFFSETS = [55, 195, 36, 16, 132, 174, 103, 125, 120, 124, 102].freeze
    SALT = 85206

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
