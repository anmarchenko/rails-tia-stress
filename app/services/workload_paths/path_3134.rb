# frozen_string_literal: true

module WorkloadPaths
  class Path3134
    INDEX = 3134
    MODEL_OFFSETS = [18, 116, 133, 176, 3, 149, 111, 32, 110].freeze
    SALT = 40332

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
