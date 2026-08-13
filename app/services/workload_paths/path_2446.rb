# frozen_string_literal: true

module WorkloadPaths
  class Path2446
    INDEX = 2446
    MODEL_OFFSETS = [142, 45, 144, 82, 175].freeze
    SALT = 87096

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
