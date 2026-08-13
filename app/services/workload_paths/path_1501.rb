# frozen_string_literal: true

module WorkloadPaths
  class Path1501
    INDEX = 1501
    MODEL_OFFSETS = [2, 130, 183, 6, 41, 55, 100, 22, 132, 144].freeze
    SALT = 61686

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
