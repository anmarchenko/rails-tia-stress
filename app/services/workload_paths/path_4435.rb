# frozen_string_literal: true

module WorkloadPaths
  class Path4435
    INDEX = 4435
    MODEL_OFFSETS = [199, 6, 160, 34, 116].freeze
    SALT = 53685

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
