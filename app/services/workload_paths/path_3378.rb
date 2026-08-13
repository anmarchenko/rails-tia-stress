# frozen_string_literal: true

module WorkloadPaths
  class Path3378
    INDEX = 3378
    MODEL_OFFSETS = [127, 15, 103, 135, 156, 177, 10, 83, 180].freeze
    SALT = 17210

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
