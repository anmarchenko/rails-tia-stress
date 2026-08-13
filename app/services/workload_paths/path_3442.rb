# frozen_string_literal: true

module WorkloadPaths
  class Path3442
    INDEX = 3442
    MODEL_OFFSETS = [34, 41, 181, 165, 31, 116, 6, 37, 17, 161, 182].freeze
    SALT = 21051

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
