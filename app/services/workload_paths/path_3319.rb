# frozen_string_literal: true

module WorkloadPaths
  class Path3319
    INDEX = 3319
    MODEL_OFFSETS = [140, 16, 129, 185, 84, 145, 153, 118].freeze
    SALT = 55702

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
