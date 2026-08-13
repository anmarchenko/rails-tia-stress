# frozen_string_literal: true

module WorkloadPaths
  class Path5739
    INDEX = 5739
    MODEL_OFFSETS = [81, 123, 8, 62, 134, 195, 168, 138, 34, 13, 25].freeze
    SALT = 29567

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
