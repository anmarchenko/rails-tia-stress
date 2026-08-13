# frozen_string_literal: true

module WorkloadPaths
  class Path0477
    INDEX = 477
    MODEL_OFFSETS = [173, 166, 130, 108, 171, 63, 157, 125, 181, 118, 76].freeze
    SALT = 86049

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
