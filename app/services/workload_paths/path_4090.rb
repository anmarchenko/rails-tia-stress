# frozen_string_literal: true

module WorkloadPaths
  class Path4090
    INDEX = 4090
    MODEL_OFFSETS = [104, 188, 30, 166, 183, 185, 89, 87, 105, 45, 65, 60].freeze
    SALT = 25380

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
