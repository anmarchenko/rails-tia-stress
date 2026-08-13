# frozen_string_literal: true

module WorkloadPaths
  class Path1176
    INDEX = 1176
    MODEL_OFFSETS = [20, 192, 55, 32, 130, 159, 175, 114].freeze
    SALT = 52922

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
