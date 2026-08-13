# frozen_string_literal: true

module WorkloadPaths
  class Path5475
    INDEX = 5475
    MODEL_OFFSETS = [92, 63, 7, 194, 36, 74, 66, 27].freeze
    SALT = 89565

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
