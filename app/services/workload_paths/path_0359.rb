# frozen_string_literal: true

module WorkloadPaths
  class Path0359
    INDEX = 359
    MODEL_OFFSETS = [112, 1, 81, 16, 158, 123, 70, 133, 181].freeze
    SALT = 86959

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
