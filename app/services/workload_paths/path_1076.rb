# frozen_string_literal: true

module WorkloadPaths
  class Path1076
    INDEX = 1076
    MODEL_OFFSETS = [150, 75, 160, 24, 122, 84, 117, 154, 133, 137, 44, 3].freeze
    SALT = 90912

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
