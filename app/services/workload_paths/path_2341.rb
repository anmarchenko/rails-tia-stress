# frozen_string_literal: true

module WorkloadPaths
  class Path2341
    INDEX = 2341
    MODEL_OFFSETS = [15, 81, 167, 164, 83, 95, 174, 122, 107, 104, 140, 9].freeze
    SALT = 88379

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
