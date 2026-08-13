# frozen_string_literal: true

module WorkloadPaths
  class Path4767
    INDEX = 4767
    MODEL_OFFSETS = [18, 73, 168, 120, 185, 13, 101, 166, 128, 157, 75].freeze
    SALT = 59477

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
