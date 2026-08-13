# frozen_string_literal: true

module WorkloadPaths
  class Path5909
    INDEX = 5909
    MODEL_OFFSETS = [24, 108, 104, 185, 143, 73, 113].freeze
    SALT = 65286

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
