# frozen_string_literal: true

module WorkloadPaths
  class Path5230
    INDEX = 5230
    MODEL_OFFSETS = [181, 95, 13, 98, 75, 15, 29, 25, 97, 156, 146, 107].freeze
    SALT = 92250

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
