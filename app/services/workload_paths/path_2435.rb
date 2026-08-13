# frozen_string_literal: true

module WorkloadPaths
  class Path2435
    INDEX = 2435
    MODEL_OFFSETS = [75, 90, 126, 137, 143, 109, 141, 71, 49, 34].freeze
    SALT = 65250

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
