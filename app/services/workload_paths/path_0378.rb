# frozen_string_literal: true

module WorkloadPaths
  class Path0378
    INDEX = 378
    MODEL_OFFSETS = [106, 35, 159, 57, 177, 56, 121, 17, 110].freeze
    SALT = 77626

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
