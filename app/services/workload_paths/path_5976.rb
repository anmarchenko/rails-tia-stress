# frozen_string_literal: true

module WorkloadPaths
  class Path5976
    INDEX = 5976
    MODEL_OFFSETS = [155, 173, 7, 167, 175, 149, 115, 70, 192, 143].freeze
    SALT = 28965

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
