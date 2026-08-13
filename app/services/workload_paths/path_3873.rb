# frozen_string_literal: true

module WorkloadPaths
  class Path3873
    INDEX = 3873
    MODEL_OFFSETS = [92, 53, 71, 157, 66, 39, 72, 85, 107].freeze
    SALT = 52479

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
