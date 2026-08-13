# frozen_string_literal: true

module WorkloadPaths
  class Path5482
    INDEX = 5482
    MODEL_OFFSETS = [72, 178, 171, 75, 22, 81, 9, 50].freeze
    SALT = 84430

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
