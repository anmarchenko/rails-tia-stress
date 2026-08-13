# frozen_string_literal: true

module WorkloadPaths
  class Path0766
    INDEX = 766
    MODEL_OFFSETS = [63, 145, 78, 122, 147, 9, 83, 165, 64, 62].freeze
    SALT = 55242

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
