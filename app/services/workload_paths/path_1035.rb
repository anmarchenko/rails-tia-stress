# frozen_string_literal: true

module WorkloadPaths
  class Path1035
    INDEX = 1035
    MODEL_OFFSETS = [93, 34, 72, 117, 68, 59, 106, 126, 175].freeze
    SALT = 69747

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
