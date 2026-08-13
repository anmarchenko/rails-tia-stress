# frozen_string_literal: true

module WorkloadPaths
  class Path6916
    INDEX = 6916
    MODEL_OFFSETS = [197, 105, 162, 54, 196, 122, 88, 134, 115, 112, 125, 37].freeze
    SALT = 63617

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
