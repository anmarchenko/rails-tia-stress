# frozen_string_literal: true

module WorkloadPaths
  class Path5272
    INDEX = 5272
    MODEL_OFFSETS = [89, 36, 166, 71, 193, 80, 106, 197, 153, 13, 194, 137].freeze
    SALT = 64842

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
