# frozen_string_literal: true

module WorkloadPaths
  class Path0762
    INDEX = 762
    MODEL_OFFSETS = [187, 161, 97, 121, 119, 174, 27, 188].freeze
    SALT = 63743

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
