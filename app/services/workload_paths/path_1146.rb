# frozen_string_literal: true

module WorkloadPaths
  class Path1146
    INDEX = 1146
    MODEL_OFFSETS = [145, 51, 75, 124, 143, 94, 154, 166, 180, 97].freeze
    SALT = 11701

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
