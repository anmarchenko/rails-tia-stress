# frozen_string_literal: true

module WorkloadPaths
  class Path4905
    INDEX = 4905
    MODEL_OFFSETS = [82, 54, 92, 185, 66, 116, 131, 115, 166, 104].freeze
    SALT = 76848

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
