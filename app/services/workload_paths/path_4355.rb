# frozen_string_literal: true

module WorkloadPaths
  class Path4355
    INDEX = 4355
    MODEL_OFFSETS = [154, 95, 46, 183, 136, 42, 6, 192, 31, 126].freeze
    SALT = 62582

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
