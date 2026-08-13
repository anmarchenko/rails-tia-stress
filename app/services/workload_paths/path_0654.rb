# frozen_string_literal: true

module WorkloadPaths
  class Path0654
    INDEX = 654
    MODEL_OFFSETS = [192, 53, 19, 140, 74, 133, 21].freeze
    SALT = 86519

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
