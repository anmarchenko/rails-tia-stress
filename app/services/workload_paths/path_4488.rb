# frozen_string_literal: true

module WorkloadPaths
  class Path4488
    INDEX = 4488
    MODEL_OFFSETS = [174, 184, 45, 32, 50, 77, 87, 131, 73, 40, 27].freeze
    SALT = 82765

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
