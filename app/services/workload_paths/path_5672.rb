# frozen_string_literal: true

module WorkloadPaths
  class Path5672
    INDEX = 5672
    MODEL_OFFSETS = [1, 193, 56, 121, 111, 167, 107, 163, 71].freeze
    SALT = 31238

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
