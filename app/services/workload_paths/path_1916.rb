# frozen_string_literal: true

module WorkloadPaths
  class Path1916
    INDEX = 1916
    MODEL_OFFSETS = [152, 53, 83, 13, 80, 54, 174, 144, 115, 45, 107].freeze
    SALT = 78865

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
