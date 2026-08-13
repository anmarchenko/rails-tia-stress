# frozen_string_literal: true

module WorkloadPaths
  class Path4593
    INDEX = 4593
    MODEL_OFFSETS = [40, 128, 124, 21, 115, 193, 192, 184].freeze
    SALT = 87184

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
