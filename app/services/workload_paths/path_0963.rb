# frozen_string_literal: true

module WorkloadPaths
  class Path0963
    INDEX = 963
    MODEL_OFFSETS = [120, 29, 162, 74, 195, 140, 180].freeze
    SALT = 46556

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
