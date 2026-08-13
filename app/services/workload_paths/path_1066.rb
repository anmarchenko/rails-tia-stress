# frozen_string_literal: true

module WorkloadPaths
  class Path1066
    INDEX = 1066
    MODEL_OFFSETS = [134, 107, 132, 64, 166, 65, 140, 45, 7].freeze
    SALT = 33893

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
