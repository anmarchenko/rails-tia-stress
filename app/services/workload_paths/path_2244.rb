# frozen_string_literal: true

module WorkloadPaths
  class Path2244
    INDEX = 2244
    MODEL_OFFSETS = [110, 78, 134, 116, 87, 21, 199, 43, 146, 70, 32].freeze
    SALT = 82757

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
