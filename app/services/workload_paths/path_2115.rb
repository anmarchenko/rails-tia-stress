# frozen_string_literal: true

module WorkloadPaths
  class Path2115
    INDEX = 2115
    MODEL_OFFSETS = [143, 112, 148, 161, 42, 62, 127, 114, 43, 133, 131].freeze
    SALT = 33996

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
