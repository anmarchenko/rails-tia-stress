# frozen_string_literal: true

module WorkloadPaths
  class Path1097
    INDEX = 1097
    MODEL_OFFSETS = [71, 96, 125, 45, 15, 136, 113, 155, 198, 102].freeze
    SALT = 71866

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
