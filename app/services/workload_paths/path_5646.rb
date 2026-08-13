# frozen_string_literal: true

module WorkloadPaths
  class Path5646
    INDEX = 5646
    MODEL_OFFSETS = [55, 29, 138, 195, 127, 81, 45, 57, 126, 66, 16, 25].freeze
    SALT = 91054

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
