# frozen_string_literal: true

module WorkloadPaths
  class Path4260
    INDEX = 4260
    MODEL_OFFSETS = [60, 4, 59, 119, 127, 151, 113, 156, 198, 129].freeze
    SALT = 51346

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
