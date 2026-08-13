# frozen_string_literal: true

module WorkloadPaths
  class Path2540
    INDEX = 2540
    MODEL_OFFSETS = [151, 62, 139, 137, 7, 71, 69, 66].freeze
    SALT = 37632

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
