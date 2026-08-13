# frozen_string_literal: true

module WorkloadPaths
  class Path5812
    INDEX = 5812
    MODEL_OFFSETS = [71, 19, 97, 189, 21, 11, 33, 31].freeze
    SALT = 84330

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
