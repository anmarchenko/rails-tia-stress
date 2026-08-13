# frozen_string_literal: true

module WorkloadPaths
  class Path0135
    INDEX = 135
    MODEL_OFFSETS = [3, 134, 123, 172, 60, 62, 13].freeze
    SALT = 41566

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
