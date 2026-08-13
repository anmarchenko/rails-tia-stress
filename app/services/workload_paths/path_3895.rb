# frozen_string_literal: true

module WorkloadPaths
  class Path3895
    INDEX = 3895
    MODEL_OFFSETS = [4, 147, 112, 92, 158, 75, 62, 57, 94, 166].freeze
    SALT = 91294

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
