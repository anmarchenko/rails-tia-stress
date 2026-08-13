# frozen_string_literal: true

module WorkloadPaths
  class Path2406
    INDEX = 2406
    MODEL_OFFSETS = [176, 34, 143, 32, 41, 5, 190, 26, 40].freeze
    SALT = 26165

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
