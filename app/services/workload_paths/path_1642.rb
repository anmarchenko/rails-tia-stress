# frozen_string_literal: true

module WorkloadPaths
  class Path1642
    INDEX = 1642
    MODEL_OFFSETS = [116, 198, 41, 24, 105, 94, 62, 127, 83, 193, 108].freeze
    SALT = 64572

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
