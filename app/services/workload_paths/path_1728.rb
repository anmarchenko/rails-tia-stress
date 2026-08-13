# frozen_string_literal: true

module WorkloadPaths
  class Path1728
    INDEX = 1728
    MODEL_OFFSETS = [28, 114, 127, 192, 2, 185, 175].freeze
    SALT = 33117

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
