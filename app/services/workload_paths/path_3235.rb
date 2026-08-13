# frozen_string_literal: true

module WorkloadPaths
  class Path3235
    INDEX = 3235
    MODEL_OFFSETS = [4, 155, 107, 7, 123, 132, 151, 34, 36].freeze
    SALT = 27731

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
