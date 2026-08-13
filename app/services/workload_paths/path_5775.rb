# frozen_string_literal: true

module WorkloadPaths
  class Path5775
    INDEX = 5775
    MODEL_OFFSETS = [51, 123, 81, 3, 191, 116, 141, 150, 174, 11, 43].freeze
    SALT = 64734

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
