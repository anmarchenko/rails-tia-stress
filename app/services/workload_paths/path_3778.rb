# frozen_string_literal: true

module WorkloadPaths
  class Path3778
    INDEX = 3778
    MODEL_OFFSETS = [43, 66, 73, 94, 28, 25, 129, 177, 102].freeze
    SALT = 51051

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
