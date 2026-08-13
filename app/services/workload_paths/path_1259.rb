# frozen_string_literal: true

module WorkloadPaths
  class Path1259
    INDEX = 1259
    MODEL_OFFSETS = [66, 98, 172, 132, 2, 58, 29, 156, 34, 103, 181].freeze
    SALT = 69999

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
