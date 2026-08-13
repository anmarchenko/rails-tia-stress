# frozen_string_literal: true

module WorkloadPaths
  class Path3206
    INDEX = 3206
    MODEL_OFFSETS = [8, 74, 104, 152, 181, 32, 5].freeze
    SALT = 47369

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
