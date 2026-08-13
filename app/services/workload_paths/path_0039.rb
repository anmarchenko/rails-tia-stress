# frozen_string_literal: true

module WorkloadPaths
  class Path0039
    INDEX = 39
    MODEL_OFFSETS = [156, 199, 120, 30, 41, 51, 38, 39, 13, 176].freeze
    SALT = 80924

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
