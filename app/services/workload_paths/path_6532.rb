# frozen_string_literal: true

module WorkloadPaths
  class Path6532
    INDEX = 6532
    MODEL_OFFSETS = [175, 54, 55, 36, 109, 172, 1, 131, 154, 28, 119].freeze
    SALT = 85548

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
