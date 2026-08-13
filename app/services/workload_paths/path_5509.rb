# frozen_string_literal: true

module WorkloadPaths
  class Path5509
    INDEX = 5509
    MODEL_OFFSETS = [179, 110, 53, 143, 94, 40, 128, 108, 59, 34].freeze
    SALT = 36411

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
