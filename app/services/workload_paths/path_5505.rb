# frozen_string_literal: true

module WorkloadPaths
  class Path5505
    INDEX = 5505
    MODEL_OFFSETS = [104, 91, 34, 189, 154, 135, 171, 142, 37, 56].freeze
    SALT = 16433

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
