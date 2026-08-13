# frozen_string_literal: true

module WorkloadPaths
  class Path3109
    INDEX = 3109
    MODEL_OFFSETS = [114, 178, 63, 22, 108, 74, 132, 73, 140].freeze
    SALT = 67034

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
