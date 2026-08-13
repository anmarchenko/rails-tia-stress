# frozen_string_literal: true

module WorkloadPaths
  class Path3634
    INDEX = 3634
    MODEL_OFFSETS = [195, 120, 167, 33, 198, 194, 30, 1, 182, 46, 38].freeze
    SALT = 26363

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
