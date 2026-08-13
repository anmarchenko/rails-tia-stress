# frozen_string_literal: true

module WorkloadPaths
  class Path0435
    INDEX = 435
    MODEL_OFFSETS = [57, 10, 101, 34, 90, 27, 4].freeze
    SALT = 71242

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
