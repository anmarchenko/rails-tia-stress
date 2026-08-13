# frozen_string_literal: true

module WorkloadPaths
  class Path0905
    INDEX = 905
    MODEL_OFFSETS = [40, 139, 99, 48, 154, 73, 175, 23, 85, 104].freeze
    SALT = 76577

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
