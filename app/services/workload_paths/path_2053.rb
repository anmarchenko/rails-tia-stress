# frozen_string_literal: true

module WorkloadPaths
  class Path2053
    INDEX = 2053
    MODEL_OFFSETS = [26, 116, 52, 90, 100].freeze
    SALT = 68051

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
