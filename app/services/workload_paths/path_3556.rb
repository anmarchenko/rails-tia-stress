# frozen_string_literal: true

module WorkloadPaths
  class Path3556
    INDEX = 3556
    MODEL_OFFSETS = [27, 166, 155, 36, 149, 68, 169, 34, 102].freeze
    SALT = 74686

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
