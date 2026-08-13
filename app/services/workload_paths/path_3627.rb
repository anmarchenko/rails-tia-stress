# frozen_string_literal: true

module WorkloadPaths
  class Path3627
    INDEX = 3627
    MODEL_OFFSETS = [189, 167, 94, 30, 127, 7, 70, 50, 104, 120, 26].freeze
    SALT = 34671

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
