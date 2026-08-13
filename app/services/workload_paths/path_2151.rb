# frozen_string_literal: true

module WorkloadPaths
  class Path2151
    INDEX = 2151
    MODEL_OFFSETS = [15, 110, 111, 150, 100, 157].freeze
    SALT = 53296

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
