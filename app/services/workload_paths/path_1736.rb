# frozen_string_literal: true

module WorkloadPaths
  class Path1736
    INDEX = 1736
    MODEL_OFFSETS = [143, 65, 3, 111, 173, 46, 135, 51].freeze
    SALT = 21958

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
