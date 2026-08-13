# frozen_string_literal: true

module WorkloadPaths
  class Path2759
    INDEX = 2759
    MODEL_OFFSETS = [4, 145, 158, 151, 87, 113, 184, 47, 33, 18, 41].freeze
    SALT = 10900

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
