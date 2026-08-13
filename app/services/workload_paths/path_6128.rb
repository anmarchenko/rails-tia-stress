# frozen_string_literal: true

module WorkloadPaths
  class Path6128
    INDEX = 6128
    MODEL_OFFSETS = [115, 127, 79, 2, 103, 180, 131, 78, 141, 172, 85, 148].freeze
    SALT = 34906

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
