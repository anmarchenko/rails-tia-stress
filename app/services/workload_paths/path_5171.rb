# frozen_string_literal: true

module WorkloadPaths
  class Path5171
    INDEX = 5171
    MODEL_OFFSETS = [31, 165, 36, 157, 187, 19, 173, 170, 4, 125, 14].freeze
    SALT = 72574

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
