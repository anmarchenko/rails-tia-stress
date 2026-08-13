# frozen_string_literal: true

module WorkloadPaths
  class Path0573
    INDEX = 573
    MODEL_OFFSETS = [107, 33, 78, 172, 9, 37, 62, 89, 151, 178, 95].freeze
    SALT = 62046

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
