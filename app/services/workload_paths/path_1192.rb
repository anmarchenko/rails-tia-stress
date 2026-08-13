# frozen_string_literal: true

module WorkloadPaths
  class Path1192
    INDEX = 1192
    MODEL_OFFSETS = [99, 191, 39, 81, 20, 31, 166, 130, 16, 46, 13].freeze
    SALT = 99042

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
