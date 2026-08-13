# frozen_string_literal: true

module WorkloadPaths
  class Path3123
    INDEX = 3123
    MODEL_OFFSETS = [84, 122, 156, 74, 89, 44, 61, 187, 10].freeze
    SALT = 39573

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
