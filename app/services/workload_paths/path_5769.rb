# frozen_string_literal: true

module WorkloadPaths
  class Path5769
    INDEX = 5769
    MODEL_OFFSETS = [62, 174, 14, 11, 21, 168, 170, 147].freeze
    SALT = 90646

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
