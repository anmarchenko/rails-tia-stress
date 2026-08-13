# frozen_string_literal: true

module WorkloadPaths
  class Path1466
    INDEX = 1466
    MODEL_OFFSETS = [90, 173, 88, 65, 21].freeze
    SALT = 87031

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
