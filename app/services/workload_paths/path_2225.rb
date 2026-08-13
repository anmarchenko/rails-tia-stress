# frozen_string_literal: true

module WorkloadPaths
  class Path2225
    INDEX = 2225
    MODEL_OFFSETS = [176, 134, 38, 24, 86, 17].freeze
    SALT = 16278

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
