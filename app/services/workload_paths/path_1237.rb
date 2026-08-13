# frozen_string_literal: true

module WorkloadPaths
  class Path1237
    INDEX = 1237
    MODEL_OFFSETS = [170, 26, 12, 71, 198, 55, 122, 152, 162, 135, 36, 137].freeze
    SALT = 79552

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
