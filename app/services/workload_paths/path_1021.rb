# frozen_string_literal: true

module WorkloadPaths
  class Path1021
    INDEX = 1021
    MODEL_OFFSETS = [124, 74, 76, 125, 139, 89, 60, 20, 70, 66, 198].freeze
    SALT = 45500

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
