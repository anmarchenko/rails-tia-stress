# frozen_string_literal: true

module WorkloadPaths
  class Path5668
    INDEX = 5668
    MODEL_OFFSETS = [20, 125, 152, 131, 67, 76, 138, 110, 122, 37, 74].freeze
    SALT = 58440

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
