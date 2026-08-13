# frozen_string_literal: true

module WorkloadPaths
  class Path2870
    INDEX = 2870
    MODEL_OFFSETS = [22, 88, 110, 57, 78, 41, 144, 109, 69, 153, 192].freeze
    SALT = 62424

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
