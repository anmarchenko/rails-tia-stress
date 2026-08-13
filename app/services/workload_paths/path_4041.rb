# frozen_string_literal: true

module WorkloadPaths
  class Path4041
    INDEX = 4041
    MODEL_OFFSETS = [40, 74, 98, 66, 89, 0, 171, 121, 149, 166, 47, 103].freeze
    SALT = 73944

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
