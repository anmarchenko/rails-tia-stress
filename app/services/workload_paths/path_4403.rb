# frozen_string_literal: true

module WorkloadPaths
  class Path4403
    INDEX = 4403
    MODEL_OFFSETS = [117, 48, 2, 187, 193].freeze
    SALT = 98113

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
