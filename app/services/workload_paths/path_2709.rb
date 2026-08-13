# frozen_string_literal: true

module WorkloadPaths
  class Path2709
    INDEX = 2709
    MODEL_OFFSETS = [166, 159, 120, 108, 52, 43, 165, 168, 191, 91, 56, 193].freeze
    SALT = 51207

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
