# frozen_string_literal: true

module WorkloadPaths
  class Path6508
    INDEX = 6508
    MODEL_OFFSETS = [80, 13, 107, 120, 193, 9, 27].freeze
    SALT = 32505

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
