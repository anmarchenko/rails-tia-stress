# frozen_string_literal: true

module WorkloadPaths
  class Path3148
    INDEX = 3148
    MODEL_OFFSETS = [36, 26, 193, 108, 147, 75, 152, 117, 76, 16].freeze
    SALT = 15061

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
