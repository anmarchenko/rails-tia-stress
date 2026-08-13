# frozen_string_literal: true

module WorkloadPaths
  class Path2467
    INDEX = 2467
    MODEL_OFFSETS = [150, 31, 22, 35, 75, 3, 38, 34, 66, 152].freeze
    SALT = 73917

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
