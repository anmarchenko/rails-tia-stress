# frozen_string_literal: true

module WorkloadPaths
  class Path0305
    INDEX = 305
    MODEL_OFFSETS = [168, 133, 31, 73, 142, 160, 53, 165, 80, 104].freeze
    SALT = 76771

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
