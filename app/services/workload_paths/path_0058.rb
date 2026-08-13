# frozen_string_literal: true

module WorkloadPaths
  class Path0058
    INDEX = 58
    MODEL_OFFSETS = [57, 1, 115, 49, 198, 168, 158].freeze
    SALT = 78808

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
