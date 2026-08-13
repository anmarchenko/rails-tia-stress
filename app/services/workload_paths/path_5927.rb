# frozen_string_literal: true

module WorkloadPaths
  class Path5927
    INDEX = 5927
    MODEL_OFFSETS = [64, 0, 100, 74, 53, 188, 15, 12, 145, 49, 123, 126].freeze
    SALT = 62545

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
