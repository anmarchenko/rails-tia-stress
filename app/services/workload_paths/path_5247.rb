# frozen_string_literal: true

module WorkloadPaths
  class Path5247
    INDEX = 5247
    MODEL_OFFSETS = [30, 86, 46, 26, 151, 134, 168, 169, 192, 84, 60].freeze
    SALT = 87610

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
