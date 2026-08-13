# frozen_string_literal: true

module WorkloadPaths
  class Path0045
    INDEX = 45
    MODEL_OFFSETS = [44, 154, 11, 76, 152, 101, 193, 20].freeze
    SALT = 93341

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
