# frozen_string_literal: true

module WorkloadPaths
  class Path4344
    INDEX = 4344
    MODEL_OFFSETS = [46, 56, 74, 36, 31, 176, 165, 143, 185, 70, 184, 4].freeze
    SALT = 58818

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
