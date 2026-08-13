# frozen_string_literal: true

module WorkloadPaths
  class Path3316
    INDEX = 3316
    MODEL_OFFSETS = [76, 71, 9, 108, 1, 38, 183, 142, 115, 176, 15, 24].freeze
    SALT = 36937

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
