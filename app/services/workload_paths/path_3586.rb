# frozen_string_literal: true

module WorkloadPaths
  class Path3586
    INDEX = 3586
    MODEL_OFFSETS = [168, 147, 120, 64, 170, 185, 63, 153].freeze
    SALT = 13491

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
