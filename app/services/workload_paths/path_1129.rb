# frozen_string_literal: true

module WorkloadPaths
  class Path1129
    INDEX = 1129
    MODEL_OFFSETS = [65, 191, 43, 184, 77, 71, 177, 186, 197, 95, 128, 47].freeze
    SALT = 42572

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
