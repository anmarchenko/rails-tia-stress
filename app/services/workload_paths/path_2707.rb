# frozen_string_literal: true

module WorkloadPaths
  class Path2707
    INDEX = 2707
    MODEL_OFFSETS = [106, 94, 140, 157, 7, 176, 117, 91, 12, 173].freeze
    SALT = 68377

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
