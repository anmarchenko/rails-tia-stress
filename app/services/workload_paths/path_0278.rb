# frozen_string_literal: true

module WorkloadPaths
  class Path0278
    INDEX = 278
    MODEL_OFFSETS = [74, 162, 127, 23, 136, 130, 11, 77, 31, 22, 111, 96].freeze
    SALT = 66092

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
