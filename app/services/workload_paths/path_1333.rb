# frozen_string_literal: true

module WorkloadPaths
  class Path1333
    INDEX = 1333
    MODEL_OFFSETS = [128, 51, 146, 12, 105, 199, 194, 4, 132, 164, 31].freeze
    SALT = 22679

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
