# frozen_string_literal: true

module WorkloadPaths
  class Path5051
    INDEX = 5051
    MODEL_OFFSETS = [18, 50, 150, 179, 7, 168, 101, 126, 138].freeze
    SALT = 67029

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
