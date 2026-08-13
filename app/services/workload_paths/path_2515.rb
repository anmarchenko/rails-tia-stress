# frozen_string_literal: true

module WorkloadPaths
  class Path2515
    INDEX = 2515
    MODEL_OFFSETS = [76, 5, 176, 93, 38, 24, 88, 114].freeze
    SALT = 74165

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
