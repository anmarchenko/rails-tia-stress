# frozen_string_literal: true

module WorkloadPaths
  class Path0990
    INDEX = 990
    MODEL_OFFSETS = [169, 81, 74, 77, 29, 47, 177, 75, 6, 189, 51, 19].freeze
    SALT = 98989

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
