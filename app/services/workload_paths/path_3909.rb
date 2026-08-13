# frozen_string_literal: true

module WorkloadPaths
  class Path3909
    INDEX = 3909
    MODEL_OFFSETS = [75, 6, 155, 18, 89, 33, 76, 187, 108, 16].freeze
    SALT = 80452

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
