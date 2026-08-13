# frozen_string_literal: true

module WorkloadPaths
  class Path2055
    INDEX = 2055
    MODEL_OFFSETS = [146, 54, 32, 64, 133, 78, 38, 102].freeze
    SALT = 32902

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
