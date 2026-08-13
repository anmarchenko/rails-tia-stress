# frozen_string_literal: true

module WorkloadPaths
  class Path4186
    INDEX = 4186
    MODEL_OFFSETS = [66, 173, 149, 185, 87, 61].freeze
    SALT = 96364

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
