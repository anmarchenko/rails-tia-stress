# frozen_string_literal: true

module WorkloadPaths
  class Path3988
    INDEX = 3988
    MODEL_OFFSETS = [166, 18, 187, 120, 75, 180].freeze
    SALT = 78656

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
