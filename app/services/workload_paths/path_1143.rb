# frozen_string_literal: true

module WorkloadPaths
  class Path1143
    INDEX = 1143
    MODEL_OFFSETS = [93, 168, 164, 142, 5, 13].freeze
    SALT = 92580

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
