# frozen_string_literal: true

module WorkloadPaths
  class Path2572
    INDEX = 2572
    MODEL_OFFSETS = [96, 98, 25, 86, 80, 154, 171, 47].freeze
    SALT = 28208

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
