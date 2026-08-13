# frozen_string_literal: true

module WorkloadPaths
  class Path1923
    INDEX = 1923
    MODEL_OFFSETS = [168, 36, 122, 23, 56, 34, 189, 114, 116, 78].freeze
    SALT = 36616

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
