# frozen_string_literal: true

module WorkloadPaths
  class Path2166
    INDEX = 2166
    MODEL_OFFSETS = [127, 118, 78, 45, 165].freeze
    SALT = 12407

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
