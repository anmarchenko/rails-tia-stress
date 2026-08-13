# frozen_string_literal: true

module WorkloadPaths
  class Path2235
    INDEX = 2235
    MODEL_OFFSETS = [28, 34, 114, 129, 79].freeze
    SALT = 68508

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
