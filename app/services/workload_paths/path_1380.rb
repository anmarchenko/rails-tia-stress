# frozen_string_literal: true

module WorkloadPaths
  class Path1380
    INDEX = 1380
    MODEL_OFFSETS = [179, 53, 50, 190, 46, 75, 16, 196, 161, 7, 145].freeze
    SALT = 82662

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
