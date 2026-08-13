# frozen_string_literal: true

module WorkloadPaths
  class Path4818
    INDEX = 4818
    MODEL_OFFSETS = [49, 127, 110, 17, 182, 128, 56].freeze
    SALT = 75203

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
